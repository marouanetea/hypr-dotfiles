pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Wayland
import "ShellComponents"

QtObject {
    id: root
    property int activeMenu: -1
    property var menuRegistry  : []

    function registerMenu(menu : var, name : string){
        menuRegistry.push({
            menu : menu,
            name : name
        });
        console.log("registered ", menu.id)
    }

    // Function to handle menu visibility via switch case
    function showMenu(name: string) {
        for (let i=0; i< menuRegistry.length; i++){
            if(menuRegistry[i].name === name)
                menuRegistry[i].menu.show();
            else
                menuRegistry[i].menu.hide();
        }
    }
}