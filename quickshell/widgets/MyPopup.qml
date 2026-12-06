import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../config"

Rectangle{
    id : root
    //position an z index
    anchors.fill : parent
    z:1
    visible : false
    focus :false

    //shadow color
    color : Config.popupShadowColor

    //block mouse events from going bellow
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onWheel: function(wheel) {
            wheel.accepted = true;
        }
        onClicked : function (mouse) {
            mouse.accepted = true;
            hide();
        }
    }

    //closes on escape and blocks all other keyboard events from going up
    Keys.onPressed: function(event) {
        if (event.key === Qt.Key_Escape) {
            hide();
        }
        event.accepted = true
    }

    //show and hide functions
    function show(){
        visible = true;
        focus = true;
        myCardFocusScope.forceActiveFocus();
    }
    function hide(){
        visible = false;
        focus = false;
    }

    MyCard{
        id : myCard
        anchors.centerIn: parent
        width : parent.width - Config.menuPadding*2
        height : myCardFocusScope.childrenRect.height + verticalPadding*2
        verticalPadding : Config.menuPadding
        horizontalPadding : Config.menuPadding
        focus : true

        rootChildren: [ //background mouse area to block clicking events from attaining the parent shadow
            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                z:-1
            }
        ]
        FocusScope {
            id : myCardFocusScope
            anchors.fill : parent
            focus : true
        }
    }

    //everything is put inside the FocusScope to delegate focus
    default property alias content: myCardFocusScope.data

    //exposing the inner card
    property alias innerCard : myCard
}