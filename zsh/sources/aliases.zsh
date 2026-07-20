#!/bin/sh

alias a='alias'
alias ag='alias | grep'
alias b='bat'
alias bgi='bw get item'
alias BGP='bw generate --lowercase --uppercase --number --special | C'
alias bs='bw sync'
alias bt='bluetoothctl'
alias btcg='bluetoothctl connect 88:0E:85:16:C2:EF'
alias btcG='bluetoothctl connect F4:2B:7D:13:4F:98'
alias btcgi='bluetoothctl connect B0:38:E2:5D:2D:FC'
alias btcp='bluetoothctl connect 70:1A:B8:66:A4:AD'
alias btcs='bluetoothctl connect 40:72:18:AA:48:91'
alias btdcg='bluetoothctl disconnect 88:0E:85:16:C2:EF'
alias btdcG='bluetoothctl disconnect F4:2B:7D:13:4F:98'
alias btdcgi='bluetoothctl disconnect B0:38:E2:5D:2D:FC'
alias btdcs='bluetoothctl disconnect 40:72:18:AA:48:91'
alias c='claude'
alias C='wl-copy'
alias cal='cal --monday'
alias cpr='cp --recursive'
alias cr='claude --resume'
alias d='docker'
alias da='docker attach'
alias db.='docker build .'
alias db='docker build'
alias dc='docker compose'
alias dcd='docker compose down'
alias dcdv='docker compose down --volumes'
alias dcpdu='docker compose --profile dev up'
alias dcu='docker compose up'
alias dcub='docker compose up --build'
alias dcuba='docker compose up --build api'
alias dcubp='docker compose up --build postgres'
alias dcubw='docker compose up --build web'
alias dcup='docker compose up postgres'
alias de='docker exec'
alias deit='docker exec --interactive --tty'
alias di='docker images'
alias disable-laptop-screen='hyprctl keyword monitor eDP-1,disable'
alias dk='docker kill'
alias DLS='disable-laptop-screen'
alias dp='docker ps'
alias dr='docker run'
alias dsp='docker system prune --all'
alias dspv='docker system prune --all --volumes'
alias dt="date +'%Y-%m-%d %H:%M:%S'"
alias duplicate-display='hyprctl keyword monitor eDP-1,preferred,auto,1 && hyprctl keyword monitor HDMI-A-1,preferred,auto,1,mirror,eDP-1'
alias ELS='enable-laptop-screen'
alias enable-laptop-screen='hyprctl keyword monitor eDP-1,preferred,auto,1'
alias f='firefox-developer-edition'
alias gA='git add --all && git status --short'
alias gAc='gA && gc'
alias gb='git branch'
alias gba='git branch --all'
alias gbc='git branch --show-current'
alias gbd='git branch --delete'
alias gbda='git branch | xargs git branch --delete'
alias gbdf='git branch --delete --force'
alias gbdfa='git branch | xargs git branch --delete --force'
alias gbsu='git branch --set-upstream-to=origin/$(git branch --show-current) $(git branch --show-current)'
alias gC='g config'
alias gca='git commit --amend'
alias gCe='gC user.email'
alias gcfxd='git clean -fxd'
alias gch-='gch -'
alias gch.='gch .'
alias gch='git checkout'
alias gchb='gch -b'
alias gcl='git clone'
alias gcnv='git commit --no-verify'
alias gd='git diff HEAD'
alias gdlb='git branch | grep -v "^\*" | xargs git branch -D'
alias gf='git fetch'
alias gi='git init'
alias gl='git log --format="%C(auto)%h %s"'
alias gL='git log'
alias gm='git merge'
alias gma='gm --abort'
alias google-chrome='google-chrome-stable'
alias gor.='gor .'
alias gor='go run'
alias gp='g pull'
alias gP='git push'
alias gpchb='git pull && git checkout -b'
alias gpgpod='gp && gpod'
alias gpgpodnirt='gpgpod && nirt'
alias gpgpodnIrt='gpgpod && nIrt'
alias gpl='gp && gl'
alias gpni='gp && ni'
alias gpnirs='gp && nirs'
alias gpnirt='gp && nirt'
alias gpnIrt='gp && nIrt'
alias gpnu='gp && nu'
alias gpnurb='gp && nurb'
alias gpnurs='gp && nurs'
alias gpnurt='gp && nurt'
alias gpo='git pull origin'
alias gpod='git pull origin development'
alias gpodni='git pull origin development && ni'
alias gpodnirs='git pull origin development && ni && nrs'
alias gpodnirt='gpod && nirt'
alias gpodnIrt='gpod && nIrt'
alias gpodnirts='gpod && nirts'
alias gpodnu='git pull origin development && nu'
alias gpodnurt='gpod && nurt'
alias gpodnurtf='gpod && nurtf'
alias gpodnurts='gpod && nurts'
alias gpodpit='gpod && pit'
alias gpodpit='gpod && pit'
alias gpodpits='gpod && pits'
alias gpodpult='gpod && pult'
alias gpodpultf='gpod && pultf'
alias gpodpultfb='gpod && pultfb'
alias gpodpults='gpod && pults'
alias gpodput='gpod && put'
alias gpodputf='gpod && putf'
alias gpodputs='gpod && puts'
alias gpput='gp && put'
alias gpu='git pull upstream'
alias gR='git remote'
alias gRa='git remote add'
alias gRao='git remote add origin'
alias grep='grep --color=auto'
alias grh='git reset HEAD'
alias gRv='git remote --verbose'
alias gs='git status --short'
alias gS='git status'
alias gsh='git stash'
alias gshl='git stash list'
alias gshp='git stash pop'
alias gt='git tag'
alias gtd='gt --delete'
alias gw='git worktree'
alias gwa='git worktree add'
alias gwl='git worktree list'
alias gwm='git worktree move'
alias gwp='git worktree prune'
alias h='history 0'
alias H='tldr'
alias hg='history 0 | grep'
alias k='kubectl'
alias K='pkill -f'
alias l.='ls -1 --color=auto --classify --directory .*'
alias l.l='l. -l --human-readable'
alias L='l --almost-all'
alias l='ls -1 --color=auto --classify'
alias lcm='git show --format=%s --no-patch'
alias ld='l --directory */'
alias lg='ls | grep'
alias lgi='lg --ignore-case'
alias Ll='L -l --human-readable'
alias ll='l -l --human-readable'
alias ls='ls -1 --color=auto --classify'
alias m='make'
alias mc='make clean'
alias mci='sudo make clean install'
alias md='mkdir'
alias mk='minikube'
alias mks='minikube status'
alias mount-usb='sudo mount /dev/sdb1 /mnt/usb'
alias nest='p exec nest'
alias nestg='p exec nest generate'
alias nestgc='p exec nest generate controller'
alias nestgh='p exec nest generate --help'
alias nestgm='p exec nest generate module'
alias nestgr='p exec nest generate resource'
alias nestgs='p exec nest generate service'
alias p='nvm use; pnpm'
alias pa='p add'
alias pad='pa --save-dev'
alias pap='pa --save-prod'
alias pb='p build'
alias pbi='p build:image'
alias pd='p dev'
alias pe='p exec'
alias pf.='p format .'
alias pf='p format'
alias pg='p --global'
alias pgl='PGPASSWORD=postgres psql -h localhost -p 5432 -U postgres postgres'
alias pi='p install'
alias pI='rnm && pi'
alias pIb='pI && pb'
alias pid='p install --dev'
alias pif='p install --frozen-lockfile'
alias pip='p install --prod'
alias pit='pi && pt'
alias pIt='rnm && pit'
alias pitf='pi && ptf'
alias pItf='pI && ptf'
alias pItfb='pI && ptfb'
alias pits='pi && pts'
alias pl='p lint'
alias plf='p lint:fix'
alias pm='p main'
alias pmg='p migration:generate'
alias pmr='p migration:run'
alias pmrp='p migration:run:prod'
alias pr='p run'
alias prisma='pnpm exec prisma'
alias prismaf='pnpm exec prisma format'
alias prismag='pnpm exec prisma generate'
alias prismamd='pnpm exec prisma migrate dev'
alias prm='p remove'
alias prs='pr start'
alias prsd='pr start:dev'
alias psd='p start:dev'
alias psi='p start:image'
alias pt='p test --maxWorkers 3'
alias pT='p TEST'
alias ptc='pt --coverage'
alias ptf='p test:fix --maxWorkers 3'
alias ptfb='ptf && pb'
alias ptfc='ptf --coverage'
alias ptfs='ptf --silent'
alias pts='pt --silent'
alias pu='p update'
alias pul='pu --latest'
alias pult='pul && pt'
alias pultb='pul && pt && pb'
alias pultf='pul && ptf'
alias pultfb='pul && ptf && pb'
alias pults='pul && pts'
alias put='pu && pt'
alias putf='pu && ptf'
alias puts='pu && pts'
alias px='nvm use && pnpx'
alias pxp='px prettier'
alias pxpw.='pxpw .'
alias pxpw='pxp --write'
alias py='python'
alias R!='reboot'
alias rmnm='rmrf node_modules'
alias rmr='rm --recursive'
alias rmrf='rm --recursive --force'
alias S!='shutdown now'
alias st='speedtest++'
alias t='tldr'
alias ts='p exec tsc'
alias unmount-usb='sudo umount /mnt/usb'
alias v.='nvim .'
alias v='nvim'
alias venv='v .env'
alias vza='v ~/dz/zsh/sources/aliases.zsh'
alias vzv='v ~/dz/zsh/sources/variables.zsh'
alias W='nmcli device wifi'
alias w='which'
alias Wc='W connect'
alias Wl='W list'
alias wotr='cd ~/dz/games/wotr && nohup java -jar WOTR-GandalfV8.jar'
alias x='nvm use && npx'
alias X='startx'
alias Y='yay'
alias y='yazi'
alias YCC='yay -Scc --noconfirm '
alias YR='yay -Rns --noconfirm'
alias YRO='yay -Rns $(yay -Qdtq) --noconfirm'
alias YY='yay --noconfirm --ignore vcmi'
alias YYS='YY -S'
alias YYYc='YY -Yc'
alias zip='zip --recurse-paths'
b64() { echo -n $1 | base64 --wrap 0}
b64c() { b64 $1 | c}
db64() { echo -n $1 | base64 --decode }
downgrade-major() { pa $1@$(find-latest-minor $1 $(( $(get-major $1) - 1 ))) }
find-latest-minor() { p info $1 versions --json | jq --raw-output '[.[] | select(test("^'$2'[0-9.]*$"))] | last | .[0:rindex(".")]' }
ga() { git add $@ && git status --short; }
gchB() { gbD $1 && gchb $1 }
get-major() { awk -F'"' '/"'$1'"/ { version = $4; sub(/^\^/, "", version); split(version, a, "."); print a[1] }' package.json }
gr() { git reset --quiet $1 && git status --short; }
nidl() { npm install --save-dev $(append-@latest "$@") }
nidlf() { npm install --save-dev --force $(append-@latest "$@") }
nidlfa() { nidlf $(print-dev-dependencies) }
nil() { npm install $(append-@latest "$@") }
nila() { nil $(print-dependencies) }
nilda() { nild $(print-dependencies) }
nilf() { npm install --force $(append-@latest "$@") }
nilfa() { nilf $(print-dependencies) }
nipl() { npm install --save-prod $(append-@latest "$@") }
padl() { pad $(append-@latest "$@") }
pal() { pa $(append-@latest "$@") }
papl() { pap $(append-@latest "$@") }
papl() { pap $(append-@latest "$@") }
pdf() { pandoc $1 --output $1.pdf; }

rotate-pngs() {
  for img in *.png; do
      (dims=$(magick identify -format '%w %h' "$img")
      read w h <<< "$dims"
      (( w > h )) && magick mogrify -rotate 90 "$img") &
  done
  wait
}

gc() {
  local message=$1
  if [ -z "$message" ]; then
    git commit
  else
    git commit --message "$message"
  fi
}

print-dependencies() {
cat package.json | jq --raw-output '.dependencies | keys | join(" ")' 
}

print-dev-dependencies() {
cat package.json | jq --raw-output '.devDependencies | keys | join(" ")' 
}

append-@latest() {
if [ $# -gt 0 ]; then printf '%s@latest ' $@; fi
}

replace-color() {
find ./src/ -type f -exec sed -i -e "s/\${COLORS.$1}/$2/g" {} \;
find ./src/ -type f -exec sed -i -e "s/COLORS.$1/'$2'/g" {} \;
}

replace-all() {
find src -type f \( -name '*.ts' -o -name '*.tsx' \) -exec sed -i -E "s/$1/$2/g" {} \;
}

bgp() {
  bw get password $1 2> /dev/null | C
}

  bcl() {
  local login_item=$(echo -n '{
  "type": 1,
  "name": "'"$1"'",
  "login": {
  "username": "'"$2"'",
  "password": "'"$3"'"
}
}' | base64)

bw create item "$login_item" && bw sync
}

create() {
  local path="$1"
  mkdir -p "$(dirname "$1")" && touch "$1"
}

uz() {
  for arg; do [[ $arg == *.zip ]] && unzip "$arg" -d "${arg%.*}" & done
}

gcldz() {
  git clone git@github.com:DamianZamolski/$1.git
}
