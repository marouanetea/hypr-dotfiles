import QtQuick
import "../Services"
import "../config"

Item{
    id: root
    property bool inverseColor: false
    property int value: 0
    property string unit: "%"
    property string state : ""
    property var icon: ""

    //exposing the basic functionalities of the innerText element
    property var color: Helpers.getHeatMapColor(inverseColor ? 100 - root.value : root.value)
    
    implicitWidth : iconText.width + innerText.width
    implicitHeight : iconText.height + innerText.height
    function getCurrentIcon() {
            // If the user passed a single string, just return it directly
            if (typeof icon === "string") {
                return icon;
            }

            if (!Array.isArray(icon) || icon.length === 0) return "";
            
            let clampedVal = Math.max(0, Math.min(100, value));
            
            let index = Math.floor((clampedVal / 100) * icon.length);
            if (index >= icon.length) {
                index = icon.length - 1;
            }
            
            return icon[index];
        }
    Item{
        id : space
        anchors.left: parent.left
        anchors.top : parent.top
        anchors.bottom : parent.bottom
        implicitWidth : (root.width - iconText.width - innerText.width)/2
    }
    Text {
        id: iconText

        anchors.left: space.right
        anchors.top : parent.top
        anchors.bottom : parent.bottom
        
        font.family: Config.nerdFontFamily
        font.pixelSize: Config.fontSizeText
        verticalAlignment : Text.AlignVCenter
        lineHeight: Config.lineHeight

        color: root.color
        text: root.state + (root.state =="" ? "" :" ")+ getCurrentIcon()
    }
    Text {
        id: innerText

        anchors.left: iconText.right
        anchors.top : parent.top
        anchors.bottom : parent.bottom
        
        font.family: Config.fontFamily
        font.pixelSize: Config.fontSizeText
        verticalAlignment : Text.AlignVCenter
        lineHeight: Config.lineHeight

        color: root.color
        text: " " + root.value +" " + root.unit
    }
}