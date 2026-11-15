//@ pragma IconTheme Papirus
//@ pragma Env QT_LOGGING_RULES = qt.qpa.wayland.textinput.warning=false

import QtQuick
import Quickshell
import Quickshell.Wayland
import "ShellComponents"
import "widgets"

ShellRoot {
    id: root

    // Variants iterates over connected screens/monitors automatically
    Variants {
        model: Quickshell.screens

        Scope {
            id: barScope
            required property var modelData // Represents the current screen

            // Pass the screen context to your bar if needed, 
            // or instantiate it directly per screen variant:
            Bar {
                screen: barScope.modelData
                onLaunchClicked: { launcher.toggle();}
            }
        }
    }
    Scope {
        Launcher {id : launcher}
    }
    Scope {
        Test {id : test}
    }
}