package main

import (
	"bufio"
	"encoding/json"
	"io"
	"log"
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"time"
)

type Error = error

const (
	laptopOutput       = "eDP-1"
	laptopEnableRule   = laptopOutput + ",preferred,auto,1"
	laptopExplicitRule = laptopOutput + ",1920x1200@60.03,0x0,1"
	laptopDisableRule  = laptopOutput + ",disable"

	lockFileName = "hypr-monitor-watch.lock"
	logFileName  = "hypr-monitor-watch.log"

	monitorSettleDelay  = 200 * time.Millisecond
	reconcileInterval   = 5 * time.Second
	verifyDelay         = 500 * time.Millisecond
	recoveryCooldown    = 30 * time.Second
	connectRetryDelay   = 500 * time.Millisecond
	connectRetryTimeout = 30 * time.Second
)

type monitor struct {
	Name     string `json:"name"`
	Disabled bool   `json:"disabled"`
}

type watcher struct {
	docked                bool
	lastRecoveryAttempt   time.Time
	recoveryHasFailedOnce bool
}

type recoveryStep struct {
	name string
	run  func()
}

func main() {
	log.SetFlags(log.Ltime)
	log.SetPrefix("hypr-monitor-watch: ")
	setUpLogFile()

	runtimeDirectory := os.Getenv("XDG_RUNTIME_DIR")
	if runtimeDirectory == "" {
		log.Fatal("XDG_RUNTIME_DIR is not set")
	}

	instanceSignature := os.Getenv("HYPRLAND_INSTANCE_SIGNATURE")
	if instanceSignature == "" {
		log.Fatal("HYPRLAND_INSTANCE_SIGNATURE is not set")
	}

	if error := acquireSingleInstanceLock(filepath.Join(runtimeDirectory, lockFileName)); error != nil {
		log.Fatalf("another instance is already running: %v", error)
	}

	eventSocketPath := filepath.Join(runtimeDirectory, "hypr", instanceSignature, ".socket2.sock")

	connection, error := connectWithRetry(eventSocketPath)
	if error != nil {
		log.Fatalf("cannot connect to %s: %v", eventSocketPath, error)
	}
	defer func() {
		if error := connection.Close(); error != nil {
			log.Printf("cannot close event socket: %v", error)
		}
	}()

	log.Printf("started, listening on %s", eventSocketPath)

	current := &watcher{}
	current.reconcile("startup")

	events := make(chan string)
	go readEvents(connection, events)

	ticker := time.NewTicker(reconcileInterval)
	defer ticker.Stop()

	for {
		select {
		case name, open := <-events:
			if !open {
				log.Print("event socket closed, exiting")
				return
			}
			time.Sleep(monitorSettleDelay)
			current.reconcile(name)
		case <-ticker.C:
			current.reconcile("")
		}
	}
}

func readEvents(connection net.Conn, events chan<- string) {
	defer close(events)
	scanner := bufio.NewScanner(connection)
	for scanner.Scan() {
		name, payload, found := strings.Cut(scanner.Text(), ">>")
		if !found || !strings.HasPrefix(name, "monitor") {
			continue
		}
		log.Printf("event %s %s", name, payload)
		events <- name
	}
	if error := scanner.Err(); error != nil && error != io.EOF {
		log.Printf("event stream failed: %v", error)
	}
}

func (w *watcher) reconcile(trigger string) {
	monitors, error := listMonitors()
	if error != nil {
		log.Printf("cannot read monitors: %v", error)
		return
	}

	docked := hasActiveExternal(monitors)
	if trigger != "" && docked != w.docked {
		log.Printf("trigger %s: docked %v -> %v (%s)", trigger, w.docked, docked, describe(monitors))
	}

	if docked {
		if !w.docked {
			w.disableLaptop(monitors)
		}
	} else {
		w.ensureLaptopEnabled(monitors)
	}
	w.docked = docked
}

func (w *watcher) disableLaptop(monitors []monitor) {
	if !hasActiveExternal(monitors) {
		log.Print("refusing to disable " + laptopOutput + ": no active external monitor")
		return
	}
	if !laptopEnabled(monitors) {
		return
	}
	applyMonitorRule(laptopDisableRule)
}

func (w *watcher) ensureLaptopEnabled(monitors []monitor) {
	if laptopEnabled(monitors) {
		w.recoveryHasFailedOnce = false
		return
	}

	if w.recoveryHasFailedOnce && time.Since(w.lastRecoveryAttempt) < recoveryCooldown {
		return
	}
	w.lastRecoveryAttempt = time.Now()

	log.Printf("no external monitor active and %s is off, recovering (%s)", laptopOutput, describe(monitors))

	steps := []recoveryStep{
		{"monitor rule", func() { applyMonitorRule(laptopEnableRule) }},
		{"config reload", func() { runHyprctl("reload") }},
		{"disable then enable", func() {
			applyMonitorRule(laptopDisableRule)
			time.Sleep(verifyDelay)
			applyMonitorRule(laptopEnableRule)
		}},
		{"explicit mode", func() { applyMonitorRule(laptopExplicitRule) }},
		{"dpms on", func() { runHyprctl("dispatch", "dpms", "on", laptopOutput) }},
	}

	for _, step := range steps {
		step.run()
		time.Sleep(verifyDelay)

		current, error := listMonitors()
		if error != nil {
			log.Printf("cannot verify monitors: %v", error)
			continue
		}
		if laptopEnabled(current) {
			log.Printf("%s recovered via %q", laptopOutput, step.name)
			w.recoveryHasFailedOnce = false
			return
		}
		log.Printf("%s still off after %q", laptopOutput, step.name)
	}

	log.Printf("all recovery steps failed for %s, backing off %s", laptopOutput, recoveryCooldown)
	w.recoveryHasFailedOnce = true
}

func runHyprctl(arguments ...string) {
	output, error := exec.Command("hyprctl", arguments...).CombinedOutput()
	if error != nil {
		log.Printf("hyprctl %s failed: %v: %s", strings.Join(arguments, " "), error, strings.TrimSpace(string(output)))
		return
	}
	log.Printf("ran hyprctl %s", strings.Join(arguments, " "))
}

func applyMonitorRule(rule string) {
	output, error := exec.Command("hyprctl", "keyword", "monitor", rule).CombinedOutput()
	if error != nil {
		log.Printf("hyprctl keyword monitor %s failed: %v: %s", rule, error, strings.TrimSpace(string(output)))
		return
	}
	log.Printf("applied monitor rule %s", rule)
}

func listMonitors() ([]monitor, Error) {
	output, error := exec.Command("hyprctl", "-j", "monitors", "all").Output()
	if error != nil {
		return nil, error
	}
	var monitors []monitor
	if error := json.Unmarshal(output, &monitors); error != nil {
		return nil, error
	}
	return monitors, nil
}

func isRealExternal(name string) bool {
	if name == laptopOutput {
		return false
	}
	return !strings.HasPrefix(name, "HEADLESS") && !strings.HasPrefix(name, "FALLBACK")
}

func hasActiveExternal(monitors []monitor) bool {
	for _, m := range monitors {
		if isRealExternal(m.Name) && !m.Disabled {
			return true
		}
	}
	return false
}

func laptopEnabled(monitors []monitor) bool {
	for _, m := range monitors {
		if m.Name == laptopOutput {
			return !m.Disabled
		}
	}
	return false
}

func describe(monitors []monitor) string {
	states := make([]string, 0, len(monitors))
	for _, m := range monitors {
		state := "on"
		if m.Disabled {
			state = "off"
		}
		states = append(states, m.Name+"="+state)
	}
	if len(states) == 0 {
		return "no monitors"
	}
	return strings.Join(states, " ")
}

func connectWithRetry(path string) (net.Conn, Error) {
	deadline := time.Now().Add(connectRetryTimeout)
	for {
		connection, error := net.Dial("unix", path)
		if error == nil {
			return connection, nil
		}
		if time.Now().After(deadline) {
			return nil, error
		}
		time.Sleep(connectRetryDelay)
	}
}

func setUpLogFile() {
	stateDirectory := os.Getenv("XDG_STATE_HOME")
	if stateDirectory == "" {
		home, error := os.UserHomeDir()
		if error != nil {
			log.Printf("cannot resolve home directory, logging to stderr only: %v", error)
			return
		}
		stateDirectory = filepath.Join(home, ".local", "state")
	}

	if error := os.MkdirAll(stateDirectory, 0o755); error != nil {
		log.Printf("cannot create %s, logging to stderr only: %v", stateDirectory, error)
		return
	}

	file, error := os.OpenFile(filepath.Join(stateDirectory, logFileName), os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0o644)
	if error != nil {
		log.Printf("cannot open log file, logging to stderr only: %v", error)
		return
	}
	log.SetOutput(io.MultiWriter(os.Stderr, file))
}

func acquireSingleInstanceLock(path string) Error {
	file, error := os.OpenFile(path, os.O_CREATE|os.O_RDWR, 0o600)
	if error != nil {
		return error
	}
	if error := syscall.Flock(int(file.Fd()), syscall.LOCK_EX|syscall.LOCK_NB); error != nil {
		if closeError := file.Close(); closeError != nil {
			log.Printf("cannot close lock file: %v", closeError)
		}
		return error
	}
	return nil
}
