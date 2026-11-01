import QtQuick
import QtQuick.Layouts
import "../Services"
import "../config"
import "../widgets"

RowLayout {
    spacing: Config.itemSpacing
    property int dumSize : 100 //set this to whatever, it works as a hint for RowLayout
    anchors.fill : parent
    //Battery
    StatDisplay {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.preferredWidth: dumSize

        value: BatteryService.capacity
        icon: ["󰂎", "󰁻","󰁼","󰁽","󰁾","󰁿","󰂀","󰂁","󰂂","󰁹"]
        state : (BatteryService.status === "Charging") ? "󰚥" : "󰚦"
        inverseColor : true
    }

    //CPU
    StatDisplay {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.preferredWidth: dumSize

        icon: ""
        value: CpuService.usage
    }

    //Temperature
    StatDisplay {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.preferredWidth: dumSize

        value: TempService.temp
        icon: "󰔏"
        unit: "°C"
    }

    //Ram
    StatDisplay {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.preferredWidth: dumSize

        icon: ""
        value: RamService.usagePercent
    }

    //network :
    Item {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.preferredWidth: dumSize*2.5

        function formatNetworkSpeed(bytes) {
            if (bytes < 1024) return (bytes).toFixed(0);
            if (bytes < 1024 * 1024) return (bytes / 1024).toFixed(0);
            return (bytes / (1024 * 1024)).toFixed(1) ;
        }
        function formatNetworkUnit(bytes) {
            if (bytes < 1024) return "B/s";
            if (bytes < 1024 * 1024) return "KB/s";
            return "MB/s";
        }

        StatDisplay {
            id : downSpeed
            anchors.top : parent.top
            anchors.bottom : parent.bottom
            anchors.left : parent.left
            color: Colors.window_fg
            icon : "󰇚"
            value : parent.formatNetworkSpeed(NetworkService.downloadBytes)
            unit : parent.formatNetworkUnit(NetworkService.downloadBytes)

            state : {
                if (NetworkService.connectionType === "wifi") return "󰖩";
                if (NetworkService.connectionType === "ethernet") return "󰈀";
                return "󰖪"; // Disconnected
            }
        }
        StatDisplay {
            anchors.top : parent.top
            anchors.bottom : parent.bottom
            anchors.left : parent.horizontalCenter
            color: Colors.window_fg
            icon : " 󰕒"
            value : parent.formatNetworkSpeed(NetworkService.uploadBytes)
            unit : parent.formatNetworkUnit(NetworkService.uploadBytes)
        }
    }
    
    
}