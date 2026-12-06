import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Networking
import "../widgets"
import "../config"
import "../Services"


MyMenuCard {
    id: root

    //size and looks
    implicitWidth : Config.menuWidth
    implicitHeight : Config.menuHeight
    innerCard.color: Qt.alpha(Colors.window_bg, Config.defaultAlpha)
    innerCard.border.width : 1
    innerCard.border.color : Colors.accent_bg_primary
    innerCard.horizontalPadding : Config.menuPadding
    innerCard.verticalPadding : Config.menuPadding

    //position
    anchors { right: true ; top: true;}
    margins {right : 4; top : 4;}

    //open and close behavior
    onShowed : {
        WifiService.enableScanWifiNetworks();
    }

    onHidden : {
        WifiService.disableScanWifiNetworks();
    }
    
    Column{
        id : title
        spacing : Config.menuSpacing
        anchors.top : parent.top
        anchors.right : parent.right
        anchors.left : parent.left
        MyText { //title
            font.pixelSize: Config.fontSizeTextHuge
            text: "Wifi"
        }
        MyText { //status                
            text:   "  " + ConnectionState.toString(WifiService.wifiDevice.state)
        }
    }
    
   
    MyButton {
        id : wifiEnabled
        anchors.right: parent.right
        anchors.top : parent.top

        width : height*3 //squarish

        iconBgColor : "transparent"
        iconFgColor : Colors.window_fg

        text : WifiService.wifiEnabled ? "wifi enabled" : "wifi disabled"
        onClicked : WifiService.toggleWifiEnabled()
    }

    MySearchButtonListView{
        id : wifiNetworks
        anchors.right : parent.right
        anchors.left : parent.left
        anchors.bottom : parent.bottom
        anchors.top : title.bottom

        model : WifiService.wifiNetworks
        modelVersion : WifiService.wifiNetworksModelVersion

        onPressed : (funcData) => {
            WifiService.selectNetwork(funcData);
            wifiPrompt.show();
        }
    }
    
    MyPopup{ //wifi popup
        id : wifiPrompt

        property Network network : WifiService.sNetwork


        Column{ //wifi normal menu
            id : wifiPrompt_title

            visible : network != null

            spacing : Config.menuSpacing
            anchors.top : parent.top
            anchors.left : parent.left
            anchors.right : parent.right

            MyText { //network name
                font.pixelSize: Config.fontSizeTextLarge
                text: wifiPrompt.network.name
            }
            MyText { //security                
                text: "Secured with : " + WifiSecurityType.toString(wifiPrompt.network.security)
            }
            MyText { //status                
                text: ConnectionState.toString(wifiPrompt.network.state)
            }
            MyText { //empty lines                
                text: " \n "
            }

            Item { //password block
                width : parent.width
                height : childrenRect.height

                MyText {
                    id : wifiPrompt_pw_text
                    text: "password : "
                }

                MyButton {
                    id : wifiPrompt_pwtoggle
                    anchors.top : wifiPrompt_pw_text.bottom
                    anchors.topMargin : Config.menuSpacing
                    anchors.right: parent.right

                    width : height //square
                    bgColor : Colors.popover_bg

                    iconBgColor : "transparent"
                    iconFgColor : Colors.window_fg

                    property bool checked : false
                    icon : checked ? "󰈉" : "󰈈"
                    onClicked : {checked = !checked;}

                }

                MyInput {
                    id: wifiPrompt_pw
                    anchors.top : wifiPrompt_pwtoggle.top
                    anchors.left : parent.left
                    anchors.right : wifiPrompt_pwtoggle.left
                    anchors.rightMargin : Config.menuSpacing
                    anchors.bottom : wifiPrompt_pwtoggle.bottom
                    innerBackground.color : "transparent"
                    focus : true
                    font.family: Config.monoFontFamily

                    readOnly : wifiPrompt.network.state != ConnectionState.Disconnected

                    placeholderText: ""
                    text : WifiService.sNetworkPW
                    echoMode: wifiPrompt_pwtoggle.checked ? TextInput.Normal : TextInput.Password
                    passwordCharacter: "*" 

                }

            }
            MyText {
                text: " "
            }
            MyButton {
            id : wifiPrompt_connect
                anchors.right: parent.right
                bgColor : Colors.popover_bg
                text : wifiPrompt.network.state === ConnectionState.Disconnected ? "connect" : "disconnect"
                enabled :   wifiPrompt.network.state === ConnectionState.Disconnected ||
                            wifiPrompt.network.state === ConnectionState.Connected;
                onClicked : wifiPrompt.toogleConnect(wifiPrompt_pw.text)
            }


        }
    }
}