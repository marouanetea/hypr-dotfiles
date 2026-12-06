import QtQuick
import Quickshell
import "../config"
Text{
    verticalAlignment : Text.AlignVCenter
    topPadding : -font.pixelSize * 0.45 + 2
    bottomPadding : -font.pixelSize * 0.6 + 5
    
    font.family: Config.fontFamily
    font.pixelSize: Config.fontSizeText
    lineHeight: Config.lineHeight

    color: Colors.window_fg
    /*
    Rectangle {
        anchors.fill : parent
        color : "transparent"
        border.color : "blue"
    }*/
}