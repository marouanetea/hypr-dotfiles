pragma Singleton

import QtQuick
import Quickshell
import "../config"

QtObject {
    id: root

    property string filter: ""
    function setFilter (value : String){
        filter = value
    }
    
    property ListModel appsModel : ListModel{}

    function updateFilter() {
        root.appsModel.clear();

        let rawApps = DesktopEntries.applications.values;
        let query = root.filter.toLowerCase().trim();
        let results = [];

        for (let i = 0; i < rawApps.length; i++) {
            let entry = rawApps[i];
            if (!entry) continue;

            let name = entry.name ? entry.name.toLowerCase() : "";
            let comment = entry.comment ? entry.comment.toLowerCase() : "";
            let exec = entry.execString ? entry.execString.toLowerCase() : "";

            // 2. Evaluate match (and compute your score here later)
            let matches = (query === "" || 
                           name.includes(query) || 
                           comment.includes(query) || 
                           exec.includes(query));

            if (matches) {
                // Placeholder score calculation
                let score = 0;
                if (name === query) score += 100;
                else if (name.startsWith(query)) score += 50;
                else if (name.includes(query)) score += 20;
                else score += 1;
                console.log(entry + "  " + score)
                results.push({
                    entry: entry,
                    score: score
                });
            }
        }
        results.sort((a, b) => b.score - a.score);

        // 4. Populate the ListModel
        for (let i = 0; i < results.length; i++) {
            root.appsModel.append({modelData : results[i].entry});
        }
        
    }

    onFilterChanged: updateFilter()

    Component.onCompleted: {
        updateFilter();
    }
}