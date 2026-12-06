import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets

import "../Services"
import "../config"
import "../widgets"

MyCard {
    id: root
    color : "transparent"
    horizontalPadding: 0
    verticalPadding: 0
    anchors.fill: parent
    ListView {
        id: mainListView
        //positioning
        anchors.fill: parent
        orientation: ListView.Horizontal
        clip: true
        spacing: 0 //set to 0 to make animations smooth
        leftMargin : Math.max((width - contentWidth) / 2 , 0 )
        boundsBehavior: Flickable.StopAtBounds

        //Active workspace selection
        currentIndex: {
            for (let i = 0; i < model.count; i++)
                if (model.get(i).wsId === HyprService.activeWorkspaceId) return i;
            return -1; // Fallback if none are active
        }

        //highlight for selected workspace
        highlight : Rectangle { 
            color: "transparent" //Colors.accent_bg_primary
            radius : Config.defaultRadius
        }
        highlightMoveDuration : 300
        highlightMoveVelocity : -1
        highlightResizeDuration : 300
        highlightResizeVelocity : -1

        // For every workspaces
        model: HyprService.workspaceModel

        //actual workspace
        delegate : MyCard {
            id: workspace
            //color
            color : "transparent"

            //positioning
            horizontalPadding: Config.ws_hPadding
            verticalPadding: Config.ws_vPadding
            //automatic growth on width, fixed on height
            implicitWidth:  (innerChildrenWidth + (horizontalPadding * 2) )* created * alive 
            implicitHeight: root.height 
            clip : true

            // WorkSpace functionality
            property bool isActive: HyprService.activeWorkspaceId === wsId
            property bool created : false
            property bool alive : ttd < 0
           
            Component.onCompleted: { created = true;}
            
            Behavior on implicitWidth {
                NumberAnimation {
                    duration: Config.geometryAnimDuration
                    easing.type: Config.geometryAnimType
                }
            }
            //highlight
            Rectangle{
                anchors.top : parent.top
                anchors.bottom : parent.bottom
                anchors.left : parent.left
                implicitWidth : wsListView.visible ? wsListView.width : emptyPlaceHolder.width
                color : workspace.isActive ? Colors.accent_bg_primary : Colors.window_fg
                opacity: workspace.isActive ? 0.6 : 0.2
                radius : Config.defaultRadius
                Behavior on color {
                    ColorAnimation {
                        duration: Config.colorAnimDuration
                        easing.type: Config.colorAnimType
                    }
                }
                Behavior on opacity {
                    NumberAnimation {
                        duration: Config.colorAnimDuration
                        easing.type: Config.colorAnimType
                    }
                }
            }
            //One empty button to swithc to the workspace
            MyButton {
            //one empty button
                id: emptyPlaceHolder
                visible : !wsListView.visible

                width : workspace.innerHeight
                height : workspace.innerHeight
                
                icon : " "
                verticalPadding : isActive ? 0 : 8
                Behavior on verticalPadding {
                    NumberAnimation {
                        duration: Config.geometryAnimDuration
                        easing.type: Config.geometryAnimType
                    }
                }
                onClicked: {
                    HyprService.focusWorkspace(wsId);
                }
            }
            //Icons
            ListView {
                id: wsListView 
                orientation: ListView.Horizontal
                clip: true
                boundsBehavior: Flickable.StopAtBounds
                spacing : 0
                model: HyprService.windowsForWorkspace(wsId)
                implicitWidth : Math.min(contentWidth,mainListView.width * 0.51)
                implicitHeight : workspace.innerHeight 

                visible : (model.length >0)

                currentIndex: {
                    for (let i = 0; i < model.length; i++)
                        if (HyprService.isActiveWindow(model[i])) return i;
                    return -1; // Fallback if none are active
                }

                //transparent highlight to force animations
                highlight : Rectangle {
                    color: "transparent";
                }

                delegate: MyButton { 
                    id: appIconButton

                    property bool isActive: HyprService.isActiveWindow(modelData)
                    anchors.verticalCenter: parent.verticalCenter
                    //no padding
                    horizontalPadding : 0
                    verticalPadding : isActive ? 0 : 5
                    Behavior on verticalPadding {
                        NumberAnimation {
                            duration: Config.geometryAnimDuration
                            easing.type: Config.geometryAnimType
                        }
                    }
                    highlightValue : 0.2 //makes highlights more pronounced then default
                    //fill vertically, and stay square
                    height : wsListView.implicitHeight
                    width : height
                    accentBgColor : "transparent"
                    highlighColor : workspace.isActive ? Colors.window_bg : Colors.window_fg

                    icon: {
                        let __ = retryTick;
                        return HyprService.iconForWindow(modelData);
                    }
                    //retrying to fetch the appIcon
                    property int retryTick: 0
                    property Timer retryTimer : Timer{
                        id: appIconLookup
                        interval : 100
                        running : true
                        repeat : appIconButton.appIcon === Config.defaultAppIcon && appIconButton.retryTick < 200
                        onTriggered: {
                            appIconButton.retryTick++;
                        }
                    }
                    
                    onClicked: {
                        HyprService.focusWindow(modelData);
                    }
                }
            }
        }
    }

}