import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../config"

PanelWindow {
    id : root

    signal showed()
    signal hidden()

    color : "transparent"
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
    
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
        if(active){
            Qt.callLater(() => { 
                focusGrab.active = active;
                showed();
            })
        }else{
            focusGrab.active = active;
            hidden();
        } 
    }

    function toggle() { 
        active = !active;
    }
    function open() {
        active = true;
    }
    function close() {
        active = false;
    }

    HyprlandFocusGrab {
        id: focusGrab
        windows: [ root ]
        active : false
        onCleared: {root.active = false;}
    }
    //Main card, exposed to the exterior, animated from the TOP
    MyCard {
        id : myCard
        anchors.top : parent.top
        anchors.topMargin : border.width
        anchors.left : parent.left
        anchors.leftMargin : border.width
        anchors.right : parent.right
        anchors.rightMargin : border.width
        implicitHeight : root.height * root.activeAnimation - 2*border.width
        clip : true
        FocusScope {
            id : myCardFocusScope
            anchors.fill : parent
            focus : true

            //key buttons 
            Keys.onPressed: (event) => {
                if (event.key === Qt.Key_Escape ) {
                    root.close();
                    event.accepted = true;
                }
            }
        }
    }

    //everything is put inside the FocusScope to delegate focus
    default property alias content: myCardFocusScope.data

    //exposing the inner card
    property alias innerCard : myCard
}