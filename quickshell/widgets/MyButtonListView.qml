import QtQuick
import QtQuick.Controls
import Quickshell
import "../widgets"
import "../config"
import "../Services"

ListView {
    id: root

    //Button signals
    signal buttonClicked(funcData : var)
    signal buttonRightClicked(funcData : var)
    signal buttonMouseEntered(funcData : var)
    signal returnKeyPressed(funcData : var)

    //beavior
    property bool enableSelect : true
    property int buttonHeight : 60 //a whatever value to be changed later
    property int lastIndex : 0

    //settings
    clip: true
    keyNavigationEnabled: true
    spacing : 1 //small spacing to prevent bleeding mouse events
    boundsBehavior : Flickable.StopAtBounds 

    //movement handling
    property bool enableMouseHover : true
    readonly property int count : model.count
    onCurrentIndexChanged : {
        enableMouseHover = false;
        positionViewAtIndex(currentIndex, ListView.Contain)}
    onMovementStarted :  {enableMouseHover = false}
    onCountChanged : {enableMouseHover = false}

    //highlight for animating scrolling in edge cases (more robust positioning is handled by setCurrentIndex(...))
    highlight : Rectangle { color: "transparent" }
    highlightMoveDuration : 0 

    //scrolling
    MouseArea {
        anchors.fill: root
        propagateComposedEvents: true
        onWheel : (wheel) => {
            if(wheel.pixelDelta.y > 0) moveCurrentIndex(-1);
            if(wheel.pixelDelta.y < 0) moveCurrentIndex(+1);
        }
    }

    //functions
    function setCurrentIndex(value : int){
        if(value < count && value > -1){
            currentIndex = value;
        }
        
    }
    function unsetCurrentIndex(){
        lastIndex = currentIndex >=0 ? currentIndex : 0;
        currentIndex = -1;
    }
    function resetCurrentIndex(){
        setCurrentIndex(lastIndex);
        lastIndex = 0;
    }
    function moveCurrentIndex(value : int){
        setCurrentIndex(currentIndex + value);
    }

    //key press handling
    Keys.onPressed: (event) => {
        if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            returnKeyPressed(model.get(currentIndex).funcData)
            event.accepted = true;
        }
    }

    property bool focusOverride : false
    property bool activeFocusOnHover : true


    delegate: MyButton {
        id: delegateItem
        required property var funcData
        required property var displayData
        required property int index

        highlightValue : 0

        width : root.width
        height : root.buttonHeight
        text : displayData.text ?? ""
        description : displayData.description ?? ""
        icon : displayData.icon ?? ""

        selected : index == root.currentIndex && root.enableSelect && (root.activeFocus || root.focusOverride)

        onClicked : {
            root.setCurrentIndex (index);
            root.buttonClicked(funcData);
        }
        onRightClicked : {
            root.setCurrentIndex (index);
            root.buttonRightClicked(funcData)
        }

        onMouseEntered : {
            if(root.enableMouseHover && root.currentIndex != index){
                root.setCurrentIndex (index);
                root.buttonMouseEntered(funcData);
            }
            if(root.activeFocusOnHover && !root.activeFocus)
                root.forceActiveFocus()
        }
        onMouseMoved : {
            if(root.enableMouseHover && root.currentIndex != index){
                root.setCurrentIndex (index);
                root.buttonMouseEntered(funcData);
            }
            if(!root.moving)  // <- The order of the if statements is importent, it's how we skip the one frame where things move
                Qt.callLater (() => {root.enableMouseHover = true});
        }
    }
}