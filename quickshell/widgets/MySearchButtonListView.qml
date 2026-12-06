import QtQuick
import Quickshell
import "../widgets"
import "../config"

Rectangle {
    id : root

    //looks
    radius : Config.defaultRadius
    color : "transparent"

    property ListModel model
    property int modelVersion : 0
    property ListModel filterdModel : ListModel{ }
    property ListModel updatedFilterdModel : ListModel{ }
    property bool unsetOnFocus : true

    signal pressed(funcData : var)
    signal buttonMouseEntered(funcData : var)

    Component.onCompleted: updateFilter();
    onModelChanged : updateFilter();
    onModelVersionChanged : updateFilter();

    Keys.forwardTo: [listView]

    property bool hasFocus : searchInput.activeFocus || listView.activeFocus

    onActiveFocusChanged: {
        if (activeFocus)
            searchInput.forceActiveFocus();
    }

    function updateFilter(){
        if(!model) return;
        
        updatedFilterdModel.clear();
        

        let query = searchInput.text.toLowerCase().trim();

        if (query === ""){
            for (let i = 0; i < model.count; i++) {
                let entry = model.get(i);
                if (!entry) continue;
                //sometimes an object loses its funcData due to another process, without being removed from here
                if (!entry.funcData) continue;
                updatedFilterdModel.append(entry);
            }
            Helpers.updateListModelById(filterdModel, updatedFilterdModel, "funcData");           
            return;
        }


        let results = []

        for (let i = 0; i < model.count; i++) {
            let entry = model.get(i);
            if (!entry) continue;
            if (!entry.funcData) continue;

            let keywords = entry.keywords ? entry.keywords.split(";") : [];
            let score = 0;

        for (let j = 0; j < keywords.length; j++) {
            let keyword = keywords[j] ? keywords[j].toLowerCase() : "";
            let baseScore = Math.pow(0.5, j);

            if (keyword.startsWith(query)) 
                score += baseScore * 0.7; 
            else if (keyword.includes(query)) 
                score += baseScore * 0.3; 
        }

            if (score > 0)
                results.push({
                    entry: entry,
                    score: score
                });
        }
        results.sort((a, b) => b.score - a.score);
    
        // Populate ListModel
        for (let i = 0; i < results.length; i++)
            updatedFilterdModel.append(results[i].entry);

        //update it in a minimal way
        Helpers.updateListModelById(filterdModel, updatedFilterdModel, "funcData");
    }

    MyInput {
        id: searchInput
        anchors.top : root.top
        anchors.right : root.right
        anchors.left : root.left
        innerBackground.border.color : "transparent"
        innerBackground.color : "transparent"
        focus : true
        onTextChanged : { 
            updateFilter();
                    //select 0
            listView.setCurrentIndex(0);
        }
    }
    Rectangle {
        id : hline
        anchors.top : searchInput.bottom
        anchors.right : parent.right
        anchors.left : parent.left
        height : 1 
        color : Colors.accent_bg_primary
    }

    MyButtonListView{
        id : listView
        anchors.top : searchInput.bottom
        anchors.topMargin : Config.defaultSpacing
        anchors.right : parent.right
        anchors.left : parent.left
        anchors.bottom : parent.bottom
        model : root.filterdModel
        focus : false
        activeFocusOnHover : !root.hasFocus
        focusOverride : root.hasFocus
        onActiveFocusChanged: {
            if (activeFocus)
                searchInput.forceActiveFocus();
        }

        onButtonClicked : (funcData) => root.pressed(funcData)
        onReturnKeyPressed : (funcData) => root.pressed(funcData)
        onButtonMouseEntered : (funcData) => root.buttonMouseEntered(funcData)
    }

    property alias innerInput : searchInput
    property alias innerHline : hline
    property alias innerButtonListView : listView
}