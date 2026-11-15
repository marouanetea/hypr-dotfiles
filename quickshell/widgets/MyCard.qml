import QtQuick
import Quickshell.Widgets
import "../config" 

// A simple card with inner padding

Rectangle {

    id: root

    //default values
    color: Colors.window_bg
    border.color: Colors.accent
    border.width: 0

    topLeftRadius: Config.defaultRadius
    topRightRadius: Config.defaultRadius
    bottomLeftRadius: Config.defaultRadius
    bottomRightRadius: Config.defaultRadius

    property int horizontalPadding: Config.defaultPadding
    property int verticalPadding: Config.defaultPadding

    property bool enableAnimation : true

    default property alias content: innerItem.data
    property alias rootChildren: root.data
    readonly property alias innerWidth : innerItem.width
    readonly property alias innerHeight : innerItem.height
    readonly property alias innerChildrenWidth : innerItem.childrenRect.width
    readonly property alias innerChildrenHeight : innerItem.childrenRect.height

    Item {
        id: innerItem
        anchors.fill: root
        anchors.topMargin: verticalPadding
        anchors.bottomMargin: verticalPadding
        anchors.leftMargin: horizontalPadding
        anchors.rightMargin: horizontalPadding
    }

    //animations
    Behavior on width {
        enabled: root.enableAnimation
        NumberAnimation {
            duration: Config.geometryAnimDuration
            easing.type: Config.geometryAnimType
        }
    }
    Behavior on height {
        enabled: root.enableAnimation
        NumberAnimation {
            duration: Config.geometryAnimDuration
            easing.type: Config.geometryAnimType
        }
    }
}