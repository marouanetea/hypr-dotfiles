import QtQuick
import Quickshell
import Quickshell.Widgets
import "../config"

//general purpose button

MyCard {
    id: root

    //---------- Signals to expose mouse functionality ----------//
    signal clicked()
    signal rightClicked()
    signal scrollUp()
    signal scrollDown()
    signal mouseEntered()
    signal mouseExited()

    rootChildren: [
        MouseArea {
            id: mouseArea
            anchors.fill: root 
            hoverEnabled: true

            acceptedButtons: Qt.LeftButton | Qt.RightButton

            onClicked: event => {
                if (event.button === Qt.RightButton) root.rightClicked();
                if (event.button === Qt.LeftButton)  root.clicked();
            }
            onWheel: wheel => {
                if (wheel.angleDelta.y > 0) root.scrollUp();
                else if (wheel.angleDelta.y < 0) root.scrollDown();
            }
            onEntered: {
                root.mouseEntered();
            }
            onExited: {
                root.mouseExited();
            }
        }
    ]
    readonly property bool hovered: mouseArea.containsMouse
    readonly property bool pressed: mouseArea.pressed

    //------ Color management ------//
    property color bgColor : "transparent"
    property color fgColor : Colors.window_fg
    property color highlighColor : Colors.window_fg
    property color accentBgColor : Colors.accent_bg_primary
    property color accentFgColor : Colors.accent_fg_primary
    property bool isActive : false
    
    property real highlightValue : 0.1
    property real highlight : highlightValue*(hovered + pressed)
    Behavior on highlight {
        NumberAnimation {
            duration: Config.colorAnimDuration
            easing.type: Config.colorAnimType
        }
    }

    color: Helpers.overlayColors(bgColor, highlighColor, highlight)
    readonly property color textColor: fgColor
    readonly property color activeColor: isActive ? Helpers.overlayColors(accentBgColor, highlighColor, highlight * accentBgColor.a) : "transparent"
    readonly property color activeTextColor:accentFgColor
    
    border.color : textColor

    //------ Font properties -------//
    property int fontPixelSize : Config.fontSizeText
    property real textLineHeight : Config.lineHeight
    property var textHorizontalAlignment : (icon =="") ? Text.AlignHCenter : Text.AlignLeft


   
    //------ Default padding and sizes ------//
    horizontalPadding: Config.buttonPadding
    verticalPadding: Config.buttonPadding 
    //------ Content ------------------------//
    property alias text: textItem.text
    property alias description: descriptionItem.text
    property string icon : ""
    //------ Animated Geometry --------------//
    property int midPointX : (icon =="") ? 0 : (text ==="" && description ==="") ? root.innerWidth : root.innerHeight
    property int midPointY : (description ==="") ? 0 : (text ==="") ? root.innerHeight :  root.innerHeight / 2

    Behavior on midPointX {
        NumberAnimation {
            duration: Config.geometryAnimDuration
            easing.type: Config.geometryAnimType
        }
    }
    Behavior on midPointY {
        NumberAnimation {
            duration: Config.geometryAnimDuration
            easing.type: Config.geometryAnimType
        }
    }

    //------ Icon ------//
    Rectangle {
        anchors.top : parent.top
        anchors.bottom : parent.bottom
        anchors.left : parent.left
        implicitWidth : midPointX
        color : "transparent"
        readonly property real sideLength: Math.min(width, height)
        Rectangle {
            width: parent.sideLength
            height: parent.sideLength
            color: activeColor
            radius : width
            anchors.centerIn: parent
        }
        IconImage {
            id: iconItem
            anchors.fill : parent
            anchors.margins: parent.width * 0.05
            source: Quickshell.iconPath(icon, true)
        }
        Text {
            id : iconTextItem
            anchors.fill: parent
            anchors.margins: 2
            fontSizeMode: Text.Fit
            font.family: Config.nerdFontFamily
            font.pixelSize: parent.height*0.8
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment : Text.AlignVCenter
            color: root.textColor
            text : (iconItem.status === Image.Ready) ? "" : icon
        }
    }
    //------ Text ------//
    Rectangle {
        anchors.top : parent.top
        anchors.right : parent.right
        implicitWidth : root.innerWidth - midPointX
        implicitHeight : root.innerHeight - midPointY
        color : "transparent"
        Text {
            id : textItem
            anchors.fill: parent
            font.family: Config.fontFamily
            font.pixelSize: fontPixelSize
            horizontalAlignment: textHorizontalAlignment
            verticalAlignment : Text.AlignVCenter
            lineHeight: textLineHeight
            color: root.textColor
        }
    }
    //------ Description ------//
    Rectangle {
        anchors.right : parent.right
        anchors.bottom : parent.bottom
        implicitWidth : root.innerWidth - midPointX
        implicitHeight : midPointY
        color : "transparent"
        Text {
            id : descriptionItem
            anchors.fill: parent
            font.family: Config.fontFamily
            font.pixelSize: fontPixelSize
            horizontalAlignment: textHorizontalAlignment
            verticalAlignment : Text.AlignVCenter
            lineHeight: textLineHeight
            color: root.textColor
        }
    }
    
}