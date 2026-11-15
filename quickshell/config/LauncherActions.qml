import QtQuick
import QtQuick.Controls
import Quickshell

ListModel {
    Component.onCompleted: {
        append({
            section : "directories",
            funcData: "open home",
            displayData: {
                text: "Home",
                icon: "user-home"
            }
        });
        append({
            section : "directories",
            funcData: "open documents",
            displayData: {
                text: "Documents",
                icon: "folder-documents"
            }
        });
        append({
            section : "directories",
            funcData: "open downloads",
            displayData: {
                text: "Downloads",
                icon: "folder-downloads"
            }
        });
        append({
            section : "directories",
            funcData: "open Projects",
            displayData: {
                text: "Projects",
                icon: "folder-projects"
            }
        });
        append({
            section : "apps",
            funcData: "open kitty",
            displayData: {
                text: "kitty",
                icon: "kitty"
            }
        });
        append({
            section : "apps",
            funcData: "open browser",
            displayData: {
                text: "Web Browser",
                icon: "chromium-browser"
            }
        });
        append({
            section : "apps",
            funcData: "open Music",
            displayData: {
                text: "Music",
                icon: "com.github.neithern.g4music"
            }
        });
        append({
            section : "power",
            funcData: "systemctl lock",
            displayData: {
                text: "Lock",
                icon: "system-lock-screen"
            }
        });
        append({
            section : "power",
            funcData: "systemctl logout",
            displayData: {
                text: "Log Out",
                icon: "system-log-out"
            }
        });
        append({
            section : "power",
            funcData: "systemctl reboot",
            displayData: {
                text: "Reboot",
                icon: "system-reboot"
            }
        });
        append({
            section : "power",
            funcData: "systemctl poweroff",
            displayData: {
                text: "Shutdown",
                icon: "system-shutdown"
            }
        });
    }
}