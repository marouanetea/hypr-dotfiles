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
    property bool isMoving : false
    onMovementStarted : {
        enableMouseHover = false;
        isMoving =true;
    }
    onMovementEnded : {isMoving = false}
    onCurrentIndexChanged : {enableMouseHover = false}

    //highlight for animating scrolling
    highlight : Rectangle { color: "transparent" }
    highlightMoveDuration : 0

    //scrolling
    MouseArea {
        anchors.fill: root
        propagateComposedEvents : true
        onWheel : (wheel) => {
            root.flick(0,wheel.angleDelta.y*10);
        }
    }

    //functions
    function unsetCurrentIndex(){
        lastIndex = currentIndex >=0 ? currentIndex : 0;
        currentIndex = -1;
    }
    function resetCurrentIndex(){
        currentIndex = lastIndex;
        lastIndex = 0;
    }
    function setCurrentIndex(value : int){
        if(value < count && value > -1)
            currentIndex = value;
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

        onClicked : root.buttonClicked(funcData)
        onRightClicked : root.buttonRightClicked(funcData)

        onMouseEntered : {
            if(root.enableMouseHover && root.currentIndex != index){
                root.currentIndex = index;
                root.buttonMouseEntered(funcData)
            }
            if(root.activeFocusOnHover && !root.activeFocus)
                root.forceActiveFocus()
        }
        onMouseMoved : {
            if(root.enableMouseHover && root.currentIndex != index){
                root.currentIndex = index;
                root.buttonMouseEntered(funcData)
            }
            if(!root.isMoving)  // <- The order of the if statements is importent, it's how we skip the one frame where things move
                root.enableMouseHover = true;
        }
    }
}