pragma Singleton

import QtQuick
import QtCore
import Quickshell
import "../config"

QtObject {
    id: root

    //search history
    property Settings historySetting : Settings {
        category: "LauncherHistory"
        // Persistent raw string stored on disk
        property string historyData: "{}"
    }
    property var launchHistory: {
        try {
            return JSON.parse(historySetting.historyData);
        } catch (e) {
            return {};
        }
    }
    function registerLaunch(entry) {
        let key = entry.name;
        if (!key) return;

        // Mutate local object
        launchHistory[key] = (launchHistory[key] || 0) + 1;

        // Persist to Settings (triggers auto-save to disk)
        historySetting.historyData = JSON.stringify(launchHistory);
        
        updateListModel();
    }
    
    property ListModel appsModel : ListModel{}
    property int appsModelVersion : 0
    property var rawApps : DesktopEntries.applications.values

function updateListModel() {
        root.appsModel.clear();

        let results = [];

        for (let i = 0; i < rawApps.length; i++) {
            let entry = rawApps[i];
            if (!entry) continue;

            let usageCount = root.launchHistory[entry.name] || 0;

            results.push({
                entry: entry,
                score: usageCount
            });
        }

        // Sort descending by calculated score
        results.sort((a, b) => b.score - a.score);

        // Populate ListModel
        for (let i = 0; i < results.length; i++) {
            root.appsModel.append({ 
                funcData: results[i].entry,
                displayData : {
                    text : results[i].entry.name,
                    description : results[i].entry.comment,
                    icon : results[i].entry.icon
                },
                keywords : results[i].entry.name + ";" + results[i].entry.comment + ";" + results[i].entry.exec
            });
        }
        appsModelVersion = appsModelVersion > 1000 ? 0 : appsModelVersion+1
    }
    onRawAppsChanged : {updateListModel(); console.log("from raw apps changed")}

    Component.onCompleted: {
        updateListModel();
    }
}