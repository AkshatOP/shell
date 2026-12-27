pragma Singleton

import QtQuick
import Quickshell
import qs.modules.focus

Singleton {
    readonly property string dir: Quickshell.shellPath("assets/sounds/focus")

    function play(file: string): void {
        if (FocusSettings.focus.chime && file)
            Quickshell.execDetached(["pw-play", `${dir}/${file}`]);
    }

    function playFocusEnd(): void {
        play(FocusSettings.focus.focusEndSound);
    }

    function playBreakEnd(): void {
        play(FocusSettings.focus.breakEndSound);
    }
}
