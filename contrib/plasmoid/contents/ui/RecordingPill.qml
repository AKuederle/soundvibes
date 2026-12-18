pragma ComponentBehavior: Bound
import QtQuick
import org.kde.layershell as Shell

Window {
    id: pill
    required property string activity
    required property int level
    transientParent: null
    visible: activity === "listening"
    flags: Qt.FramelessWindowHint | Qt.WindowDoesNotAcceptFocus | Qt.WindowTransparentForInput
    color: "transparent"
    width: 124
    height: 52
    Shell.Window.screenConfiguration: Shell.Window.ScreenFromQWindow
    Shell.Window.scope: "soundvibes-recording"
    Shell.Window.anchors: Shell.Window.AnchorTop
    Shell.Window.layer: Shell.Window.LayerTop
    Shell.Window.keyboardInteractivity: Shell.Window.KeyboardInteractivityNone
    Shell.Window.exclusionZone: 0

    property var samples: []
    onVisibleChanged: samples = []
    Timer {
        interval: 60
        repeat: true
        running: pill.visible
        onTriggered: pill.samples = [pill.level, ...pill.samples.slice(0, 10)]
    }

    Rectangle {
        id: capsule
        anchors.centerIn: parent
        width: 114
        height: 32
        radius: 16
        color: "#f2171b22"
        border.color: "#60ffffff"
        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            x: 13
            width: 10
            height: 10
            radius: 5
            color: "#ff807a"
            Rectangle {
                anchors.centerIn: parent
                width: 18
                height: 18
                radius: 9
                color: "#ff685e"
                SequentialAnimation on opacity {
                    running: pill.visible
                    loops: Animation.Infinite
                    NumberAnimation { from: 0.08; to: 0.32; duration: 720; easing.type: Easing.InOutSine }
                    NumberAnimation { to: 0.08; duration: 720; easing.type: Easing.InOutSine }
                }
            }
        }
        Repeater {
            model: 11
            Rectangle {
                required property int index
                x: 32 + index * 6.5
                y: (capsule.height - height) / 2
                width: 4
                radius: 2
                height: 4 + (pill.samples[10 - index] ?? 0) * (1.45 - Math.abs(index - 5) * 0.17)
                color: Qt.rgba(0.39 - index * 0.012, 0.93 - index * 0.022, 0.69 + index * 0.03, 1)
                Behavior on height { NumberAnimation { duration: 85; easing.type: Easing.OutQuad } }
            }
        }
    }
}
