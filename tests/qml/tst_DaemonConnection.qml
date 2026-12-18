import QtQuick
import QtTest
import "../../contrib/plasmoid/contents/ui" as Widget

TestCase {
    name: "PlasmoidDaemonConnection"
    when: windowShown
    Widget.DaemonConnection { id: backend }
    Widget.RecordingIndicators { id: indicators; activity: backend.activity; level: backend.level }
    function test_live_dbus_connection() {
        tryCompare(backend, "connected", true, 5000);
        compare(backend.activity, "idle");
        compare(indicators.count, Qt.application.screens.length);
        const pill = indicators.objectAt(0);
        compare(pill.screen.name, Qt.application.screens[0].name);
        compare(pill.visible, false);
        compare(pill.level, 0);
        compare(backend.recordings.length, 1);
        compare(backend.recordings[0].text, "Full_Unicode 十\nsecond line");
        backend.copyRecording("missing-id");
        tryVerify(() => backend.errorMessage.length > 0);
        const recordingId = backend.recordings[0].id;
        backend.copyRecording(recordingId);
        tryCompare(backend, "activity", "listening", 5000);
        tryCompare(pill, "visible", true);
        tryCompare(pill, "level", 9);
        tryVerify(() => pill.samples.includes(9));
        pill.activity = "processing";
        tryCompare(pill, "visible", false);
        pill.activity = Qt.binding(() => backend.activity);
        tryCompare(pill, "visible", true);
        backend.copyRecording(recordingId);
        tryCompare(backend, "connected", false, 5000);
        compare(backend.activity, "offline");
        tryCompare(pill, "visible", false);
        compare(backend.recordings.length, 0);
    }
}
