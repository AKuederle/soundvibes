pragma ComponentBehavior: Bound
import QtQuick

Instantiator {
    id: indicators
    required property string activity
    required property int level
    model: Qt.application.screens
    delegate: RecordingPill {
        required property var modelData
        screen: modelData
        activity: indicators.activity
        level: indicators.level
    }
}
