pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import qs.utils

// Focus Suite settings. Stored in their own file rather than in the C++ config,
// so upstream config changes never conflict with this feature.
Singleton {
    id: root

    readonly property alias focus: adapter

    function save(): void {
        file.writeAdapter();
    }

    FileView {
        id: file

        path: `${Paths.config}/focus.json`
        blockLoading: true
        watchChanges: true
        printErrors: false
        onFileChanged: reload()

        JsonAdapter {
            id: adapter

            property int focusMins: 25
            property int shortBreakMins: 5
            property int longBreakMins: 15
            property int cyclesBeforeLongBreak: 4
            property bool autoPlay: true
            property bool autoDnd: true
            property bool chime: true
            property string focusEndSound: "Iapetus.wav"
            property string breakEndSound: "Tinkerbell.wav"
            property int dailyGoalMins: 240
            property int streakThresholdMins: 30
            property list<string> subjects: []
        }
    }
}
