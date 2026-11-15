pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

QtObject {
    id: root

    readonly property string jsonPath:  Quickshell.env("HOME") + "/.config/cache/wallpapers/wallpapers.json"

    // Use FileView instead of File, with blockLoading so data is ready instantly
    property FileView cacheFile : FileView {
        path: root.jsonPath
        blockLoading: true
        watchChanges: true

        onFileChanged: this.reload();
    }

    readonly property var wallpaperData: JSON.parse(cacheFile.text())
    onWallpaperDataChanged : populate();

    // ListModel 1: All available wallpapers
    property ListModel wallpapersModel : ListModel{}

    function populate(){
        console.log("populate called")
        wallpapersModel.clear();
        for (let i =0; i<wallpaperData.length;i++){
            wallpapersModel.append({
                funcData: {
                    wallpaper : wallpaperData[i].wallpaper,
                    source_colors : wallpaperData[i].source_colors
                },
                displayData: {
                    text: "",
                    description : "",
                    icon: wallpaperData[i].thumbnail
                }
            });
        }
    }
}