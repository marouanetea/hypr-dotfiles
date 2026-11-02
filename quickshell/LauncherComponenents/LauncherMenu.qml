import QtQuick
import Quickshell
import "../widgets"
import "../Services"

Item{
    id : root
    MyInput {
        id: searchInput
        anchors.top : parent.top
        anchors.right : parent.right
        anchors.left : parent.left
        implicitHeight : 50
        onTextChanged : { DesktopEntriesService.setFilter(text);}
    }
    Rectangle{
        anchors.top : searchInput.bottom
        anchors.topMargin : 20
        anchors.right : parent.right
        anchors.left : parent.left
        anchors.bottom : parent.bottom
        color : "transparent"
        ListView {
            id: srListView
            anchors.fill : parent
            clip: true

            keyNavigationEnabled: false 
            model : DesktopEntriesService.appsModel

            delegate: MyButton {
                id: delegateItem
                width : srListView.width
                height : 60
                text : modelData.name
                description : modelData.comment
                icon : modelData.icon
                onClicked : {modelData.execute();}
            }
        }
    }
}