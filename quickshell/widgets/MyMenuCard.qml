import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../config"

PanelWindow {
    id : root
    color : "transparent"
    
    //single source of truth on activation
    property bool active : false
    property real activeAnimation : active ? 1.0 : 0.0
     Behavior on activeAnimation {
        NumberAnimation {
            duration: Config.geometryAnimDuration
            easing.type: Config.geometryAnimType
        }
    }
    visible : activeAnimation > 0.0
    onActiveChanged : {
        Qt.callLater(() => { focusGrab.active = active;})
        // --- Clear focus when the panel deactivates ---
        if (!active) {
                clearFocusRecursive(root.contentItem)
        }
    }

    function toggle() { 
        active = !active;
    }

    HyprlandFocusGrab {
        id: focusGrab
        windows: [ root ]
        active : false
        onCleared: {root.active = false;}
    }

    function clearFocusRecursive(item) {
        if (!item) return;

        // If this specific child holds focus, strip it
        if (item.activeFocus || item.focus) {
            item.focus = false;
            console.log("Cleared focus from:", item);
        }

        // Recursively check all visual children
        if (item.children) {
            for (let i = 0; i < item.children.length; i++) {
                clearFocusRecursive(item.children[i]);
            }
        }
    }

    //Main card, exposed to the exterior, animated from the TOP
    MyCard {
        id : myCard
        anchors.top : parent.top
        anchors.left : parent.left
        anchors.right : parent.right
        implicitHeight : root.height * root.activeAnimation
        clip : true
    }
    
    default property alias content: myCard.content

    property alias cardColor: myCard.color
    property alias cardBorder: myCard.border
    property alias horizontalPadding: myCard.horizontalPadding
    property alias verticalPadding: myCard.verticalPadding
}