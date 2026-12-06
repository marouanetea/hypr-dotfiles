import QtQuick
import QtQuick.Controls

import "../config"

TextField {
    id: root

    property bool disableRightLeftKeys : false //todo : implement this
    color: Colors.window_fg
    placeholderTextColor: Colors.window_fg

    selectionColor: Colors.accent_bg_primary
    selectedTextColor: Colors.accent_fg_primary
    
    leftPadding: Config.defaultInputPadding
    rightPadding: Config.defaultInputPadding

    font.family: Config.fontFamily
    font.pixelSize: Config.fontSizeText
    verticalAlignment : Text.AlignVCenter
    height : Config.defaultInputHeight
    
    //Background rectangle

    background : Rectangle {
        id : backgroundRect
        radius: Config.defaultRadius
        color: Colors.window_bg

        border.color: root.activeFocus ? Colors.accent_bg_primary : Colors.accent_fg_secondary
        border.width: 1
    }

    //disable right clicking
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.RightButton
        propagateComposedEvents: true
        onPressed: function(mouse) {
            mouse.accepted = true
        }
        onClicked: function(mouse) {
            mouse.accepted = true
        }
    }

    property alias innerBackground : backgroundRect
}