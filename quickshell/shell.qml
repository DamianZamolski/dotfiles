import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Pipewire
import Quickshell.Services.UPower
import Quickshell.Wayland

PanelWindow {
    id: root
    readonly property string fontFamily: "SauceCodePro Nerd Font Mono"
    readonly property int fontSize: 24
    readonly property color fg: "#000000"
    readonly property color bg: "#fafafa"
    readonly property color accent: "#50a14f"
    readonly property int barHeight: fontSize * 1.5

    property var urgentIds: ({})

    anchors.top: true
    anchors.left: true
    anchors.right: true

    implicitHeight: barHeight
    color: "#fafafa"

    Connections {
        target: Hyprland
        function onRawEvent(event) {
            if (event.name !== "urgent") return;
            const norm = a => (a || "").replace(/^0x/, "").toLowerCase();
            const addr = norm(event.data);
            const t = Hyprland.toplevels.values.find(t => norm(t.address) === addr);
            const id = t?.workspace?.id;
            if (id === undefined || id < 1 || id > 9) return;
            if (id === Hyprland.focusedWorkspace?.id) return;
            root.urgentIds = Object.assign({}, root.urgentIds, { [id]: true });
        }
        function onFocusedWorkspaceChanged() {
            const id = Hyprland.focusedWorkspace?.id;
            if (id === undefined || !root.urgentIds[id]) return;
            const next = Object.assign({}, root.urgentIds);
            delete next[id];
            root.urgentIds = next;
        }
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    QtObject {
        id: stats
        property string mem: "?"
    }

    Process {
        id: statsProc
        command: ["sh", "-c", "free -h | awk '/^Mem:/ {print $7}'"]
        stdout: StdioCollector {
            onStreamFinished: {
                stats.mem = this.text.trim();
            }
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: if (!statsProc.running) statsProc.running = true
    }

    RowLayout {
        anchors.fill: parent

        RowLayout {
            spacing: 0

            Repeater {
                model: 9

                Rectangle {
                    required property int modelData
                    readonly property int wsId: modelData + 1
                    readonly property var ws: Hyprland.workspaces.values.find(w => w.id === wsId)
                    readonly property bool isActive: Hyprland.focusedWorkspace?.id === wsId
                    readonly property bool occupied: (ws?.toplevels?.values?.length ?? 0) > 0
                    readonly property bool isUrgent: root.urgentIds[wsId] === true && occupied
                    Layout.preferredWidth: barHeight
                    Layout.fillHeight: true
                    color: bg
                    opacity: (isActive || occupied || isUrgent) ? 1.0 : 0.4

                    Text {
                        anchors.centerIn: parent
                        text: parent.wsId
                        color: fg
                        font.family: fontFamily
                        font.pixelSize: fontSize
                        font.weight: parent.isActive ? Font.Bold : Font.Normal
                    }

                    Rectangle {
                        visible: parent.isUrgent
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        height: 2
                        color: fg
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Hyprland.dispatch("workspace " + parent.wsId)
                    }
                }
            }
        }

        Item { Layout.fillWidth: true }

        RowLayout {
            spacing: fontSize * 2

            Text {
                text: "󰍛 " + stats.mem
                color: fg
                font.family: fontFamily
                font.pixelSize: fontSize
            }

            Text {
                readonly property var sink: Pipewire.defaultAudioSink
                text: "󰕾 " + Math.round((sink?.audio?.volume ?? 0) * 100) + "%"
                color: fg
                font.family: fontFamily
                font.pixelSize: fontSize

                PwObjectTracker {
                    objects: [ Pipewire.defaultAudioSink ]
                }
            }

            Text {
                readonly property var dev: UPower.displayDevice
                readonly property bool charging: dev.state === UPowerDeviceState.Charging
                text: (charging ? "󰂄 " : "󰁹 ") + Math.round(dev.percentage * 100) + "%"
                color: fg
                font.family: fontFamily
                font.pixelSize: fontSize
            }

            Text {
                text: Qt.locale("pl_PL").toString(clock.date, "yyyy-MM-dd dddd HH:mm")
                color: fg
                font.family: fontFamily
                font.pixelSize: fontSize
            }
        }
    }
}
