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
    signal mouseMoved()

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
            onPositionChanged : {
                root.mouseMoved();
            }
        }
    ]
    readonly property bool hovered: mouseArea.containsMouse
    readonly property bool pressed: mouseArea.pressed

    //------ Color management -----------------------------------------//

    property color bgColor : "transparent"
    property color fgColor : Colors.window_fg
    property color accentBgColor : Colors.accent_bg_primary
    property color accentFgColor : Colors.accent_fg_primary
    property color iconBgColor : "transparent"
    property color iconFgColor : Colors.window_fg
    property color highlighColor : Colors.window_fg
    
    property bool selected : false
    
    property real highlightValue : 0.1
    property real highlight : highlightValue*(hovered + pressed)
    Behavior on highlight {
        NumberAnimation {
            duration: Config.colorAnimDuration
            easing.type: Config.colorAnimType
        }
    }

    
    readonly property color buttonFgColor: selected? accentFgColor : fgColor
    readonly property color buttonBgColor : selected? accentBgColor : bgColor
    readonly property color iconBg : selected? accentBgColor : iconBgColor
    readonly property color iconFg : selected? accentFgColor : iconFgColor
    
    color: Helpers.overlayColors(buttonBgColor, highlighColor, highlight)
    border.color : buttonFgColor

    //------ Font properties -------//
    property int descriptionFontSize : Config.fontSizeTextSmall
    property int textFontSize : Config.fontSizeText
    property real textLineHeight : Config.lineHeight
    property var textHorizontalAlignment : (icon =="") ? Text.AlignHCenter : Text.AlignLeft
    property var textElide : Text.ElideRight
    property var textWrap : Text.NoWrap
   
    //------ Default padding and sizes ------//
    horizontalPadding: Config.defaultPadding
    verticalPadding: Config.defaultPadding 
    width : Config.defaultButtonWidth
    height : Config.defaultButtonHeight
    //------ Content aliases ------------------------//
    property alias text: textItem.text
    property alias description: descriptionItem.text
    property string icon : ""
    //------ Animated Geometry --------------//
    property int midPointX : (icon =="") ? 0 : (text =="" && description =="") ? innerWidth : innerHeight
    property int midPointY : (description =="") ? 0 : (text =="") ? innerHeight :  innerHeight / 2
    property int midPointPadding : (icon =="") ? 0 : horizontalPadding

    Behavior on midPointX {
        enabled: root.enableAnimation
        NumberAnimation {
            duration: Config.geometryAnimDuration
            easing.type: Config.geometryAnimType
        }
    }
    Behavior on midPointY {
        enabled: root.enableAnimation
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
            color: iconBg
            radius : width
            anchors.centerIn: parent
            visible : iconItem.status != Image.Ready
            Text {
                id : iconTextItem
                anchors.fill: parent
                fontSizeMode: Text.Fit
                font.family: Config.nerdFontFamily
                font.pixelSize: parent.height*0.8
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment : Text.AlignVCenter
                color: iconFg
                text : icon
            }
        }
        IconImage {
            id: iconItem
            anchors.fill : parent
            source: Quickshell.iconPath(icon, true)
        }
    }
    //------ Text ------//
    Rectangle {
        anchors.top : parent.top
        anchors.right : parent.right
        implicitWidth : root.innerWidth - midPointX - midPointPadding
        implicitHeight : root.innerHeight - midPointY
        color : "transparent"
        Text {
            id : textItem
            anchors.fill: parent
            font.family: Config.fontFamily
            font.pixelSize: textFontSize
            elide : textElide
            wrapMode : textWrap
            horizontalAlignment: textHorizontalAlignment
            verticalAlignment : Text.AlignVCenter
            lineHeight: textLineHeight
            color: buttonFgColor
        }
    }
    //------ Description ------//
    Rectangle {
        anchors.right : parent.right
        anchors.bottom : parent.bottom
        implicitWidth : root.innerWidth - midPointX - midPointPadding
        implicitHeight : midPointY
        color : "transparent"
        Text {
            id : descriptionItem
            anchors.fill: parent
            font.family: Config.fontFamily
            font.pixelSize: descriptionFontSize
            elide : textElide
            wrapMode : textWrap
            horizontalAlignment: textHorizontalAlignment
            verticalAlignment : Text.AlignVCenter
            lineHeight: textLineHeight
            color: buttonFgColor
        }
    }
    
}