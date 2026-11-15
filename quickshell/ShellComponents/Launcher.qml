import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../LauncherComponenents"
import "../widgets"
import "../config"
import "../Services"


MyMenuCard {
    id: root

    //size and looks
    implicitWidth : Config.launcherWidth
    implicitHeight : Config.launcherHeight
    innerCard.color: Qt.alpha(Colors.window_bg, Config.defaultAlpha)
    innerCard.border.width : 1
    innerCard.border.color : Colors.accent_bg_primary
    innerCard.horizontalPadding : Config.launcherPadding
    innerCard.verticalPadding : Config.launcherPadding

    //position
    anchors { left: true ; top: true;}
    margins {left : 4; top : 4;}

    MySearchButtonListView {
        id : appsSearchListView
        anchors.top : parent.top
        anchors.bottom : parent.bottom
        anchors.left : parent.left
        width : parent.width*0.7
        color : Qt.alpha(Colors.accent_fg_secondary, Config.defaultAlpha)

        innerButtonListView.buttonHeight : Config.launcherButtonHeight

        model : DesktopEntriesService.appsModel
        modelVersion : DesktopEntriesService.appsModelVersion
        onPressed : (funcData) => {
            funcData.execute();
            root.close();
        }
        KeyNavigation.right : sidemenuListView
    }

    MyButtonListView{
        id : sidemenuListView

        anchors.top : parent.top
        anchors.bottom : parent.bottom
        anchors.left : appsSearchListView.right
        anchors.leftMargin : Config.launcherPadding
        anchors.right : parent.right

        buttonHeight : Config.sideMenuButtonHeight

        model : LauncherActions {}

        KeyNavigation.left : appsSearchListView

        function execute (funcData : var) {
            funcData.execute();
            root.close();
        }
        onButtonClicked : (funcData) => execute(funcData);
        onReturnKeyPressed : (funcData) => execute(funcData);

        section.property : "section"
        section.delegate : Rectangle {
            anchors.right : parent.right
            anchors.left : parent.left
            height : (section != "directories") ? Config.launcherPadding : 0
            color : "transparent"
            clip : true
            Rectangle {
                anchors.right : parent.right
                anchors.left : parent.left
                height : 0.9 // we set it to this to bypass some weird glitches that makes it thicker than 1
                anchors.verticalCenter: parent.verticalCenter
                color : Colors.accent_bg_primary
            }
        }
    }
}