import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../LauncherComponenents"
import "../widgets"

MyMenuCard {
    id: root

    implicitWidth : 500
    implicitHeight : 500
    color: "transparent"


    //position
    anchors { left: true ; top: true;}
    margins {left : 8; top : 8;}
    LauncherMenu{
        anchors.fill : parent
    }
}