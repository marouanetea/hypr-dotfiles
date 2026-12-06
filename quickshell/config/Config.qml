pragma Singleton
import QtQuick

QtObject {
    // Fonts
    property string fontFamily: "Dubai"
    property string nerdFontFamily : "JetBrainsMono Nerd Font Propo"
    property string monoFontFamily : "Adwaita Mono"
    property int fontSizeText: 14
    property int fontSizeTextSmall : 12
    property int fontSizeTextMedium: 16
    property int fontSizeTextLarge: 20
    property int fontSizeTextHuge: 50
    property real lineHeight: 0.6

    //general values
    property int defaultRadius: 10
    property int defaultSpacing : 4
    property int defaultPadding : 4
    property real defaultAlpha : 0.8

    //input
    property int defaultInputPadding : 12
    property int defaultInputHeight : 40

    //buttons
    property int defaultButtonWidth : 100
    property int defaultButtonHeight : 50

    //Launcher
    property int launcherWidth : 600
    property int launcherHeight : 652
    property int launcherPadding : 8
    property int sideMenuButtonHeight : 45
    property int launcherButtonHeight : 58

    //menus
    property int menuWidth : 500
    property int menuHeight : 500
    property int menuPadding : 16
    property int menuSpacing : 8
    property int buttonHeight : 58

    //popup
    property real popupShadowAlpha : 0.9
    property var popupShadowColor : Qt.alpha("black", popupShadowAlpha)


    // Spacings & Layout
        //card defaults
        property int cardPadding: 10

        // bar : 
        property int barWidthUnit: 60
        property int barHeight: 40
        property int barHorizontalPadding: 12
        property int barVerticalPadding: 4
        property int itemSpacing: 4
        property int generalPadding: 6
        property int scrollUnitIncrement: 5
        property int barMargin : 4
        property real barAlpha : 0.8
        property int barRadius : 15

        

        //workspaces
        property int ws_hPadding : 2
        property int ws_vPadding : 2
        property int appIconButtonPadding : 2
        property int workspacePaddin : 2
        property int appIconButtonBorderRadius : 40
        property int wsIndicatorHeight : 2
        property int wsIndicatorWidth : 2
        property int wsEmptyWidth : 8
        property int wsScrollAnimationDuration : 300

        property int wsHighlightMarginV : 0
        property int wsHighlightMarginH : 0



    // Radii
    

    //process 
    property int timerInterval: 1000

    //icons
    property string defaultAppIcon: "applications-all"

    //animations:
    property int colorAnimDuration: 150
    property var colorAnimType: Easing.InOutCubic

    property int geometryAnimDuration: 150
    property var geometryAnimType: Easing.InOutCubic
}