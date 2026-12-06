pragma Singleton

import QtQuick
import QtCore
import Quickshell
import Quickshell.Networking
import Quickshell.Io
import "../config"
import "../widgets"

QtObject {
    id : root
    //Enable disable wifi
    property bool wifiEnabled : Networking.wifiEnabled
    function toggleWifiEnabled () {Networking.wifiEnabled = !Networking.wifiEnabled}
    
    //wifi device
    property WifiDevice wifiDevice : {
        let devices = Networking.devices
        for(let i=0; i<devices.values.length; i++)
            if(devices.values[i].type === DeviceType.Wifi)
                return devices.values[i];
    }

    //wifi networks list model
    property ListModel wifiNetworks : ListModel{}
    property ListModel updatedWifiNetworks : ListModel{}
    property int wifiNetworksModelVersion : 0
    function populateWifiNetworks(){
        let networks = wifiDevice.networks.values;

        updatedWifiNetworks.clear();

        for(let i=0; i<networks.length; i++){
            let name = networks[i].name
            let description =   ConnectionState.toString(networks[i].state) + 
                                ", " +  WifiSecurityType.toString(networks[i].security)
            let icon = wifiSignalIcon(networks[i].signalStrength)
            let keywords = networks[i].name
            let funcData = networks[i].name

            updatedWifiNetworks.append({ 
                funcData: funcData,
                displayData : {
                    text : name,
                    description : description,
                    icon : icon
                },
                keywords : keywords
            });
        }

        Helpers.updateListModelById(wifiNetworks, updatedWifiNetworks, "funcData")

        wifiNetworksModelVersion = wifiNetworksModelVersion > 1000 ? 0 : wifiNetworksModelVersion+1
    }

    function enableScanWifiNetworks() {
        if(!wifiDevice) return;
        if(!wifiDevice.scannerEnabled){
            wifiDevice.scannerEnabled = true;
            scanStopTimer.restart();
            root.populateWifiNetworks();//attempt a populate for giggles
        }      
    }

    function disableScanWifiNetworks(){
        if(!wifiDevice) return;
        if(wifiDevice.scannerEnabled){
            wifiDevice.scannerEnabled = false;
            scanStopTimer.stop();
        }
    }

    property Timer scanStopTimer : Timer {
        interval: 1000
        repeat: true
        onTriggered: {
            root.populateWifiNetworks();
        }
    }

    property bool updating : wifiDevice.scannerEnabled
    Component.onCompleted : updateWifiNetworks();

    //network operations
    property Network sNetwork
    function selectNetwork (name : string){
        sNetwork = null;
        let networks = wifiDevice.networks.values;
        for(let i=0; i<networks.length; i++){
            if(networks[i].name === name){
                sNetwork = networks[i];
                break;
            }
        }

        fetchSNetworkPW();
    }

    //network pw
    property string sNetworkPW
    function fetchSNetworkPW () {
        sNetworkPW = "";
        if(!sNetwork || !sNetwork.known)
            return;
        let target = sNetwork.name;
        pwQuerryProcess.command = [
            "nmcli",
            "-s",
            "-g",
            "802-11-wireless-security.psk",
            "connection",
            "show",
            target
        ]
        pwQuerryProcess.running = true
    }
    property Process pwQuerryProcess : Process {
        running: false

        stdout: StdioCollector {
            onStreamFinished: {
                root.sNetworkPW = this.text.trim();
            }
        }
    }

    //connection
    function connetToNetwork(pw : string){
        if(!sNetwork || sNetwork.state !=ConnectionState.Disconnected)
            return;
        if(pw === "")
            sNetwork.connect();
        else
            sNetwork.connectWithPsk(pw)
    }

    //misilianious helpers
    function wifiSignalIcon(strength) {
        const s = Math.max(0, Math.min(1, Number(strength) || 0))

        if (s <= 0.05)  return "󰤯" 
        if (s < 0.3)    return "󰤟"
        if (s < 0.6)    return "󰤢" 
        if (s < 0.8)    return "󰤥" 
                        return "󰤨"                
    }
}