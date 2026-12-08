import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: settingsandinfo
    allowedOrientations: Orientation.All

    SilicaFlickable{
        VerticalScrollDecorator {}
        anchors.fill: parent
        contentHeight: column.height
        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: qsTr("Settings")
            }

            Slider {
                id:             remorseTimeSlider
                width:          parent.width
                minimumValue:   100
                maximumValue:   6000
                value:          3000
                stepSize:       100
                label:          qsTr("Time to commit scores")
                valueText:      (value / 1000).toFixed(1) + " s"
                Component.onCompleted: value = remorseTime.value
                onReleased:     remorseTime.value = value
            }

            TextSwitch {
                text:           qsTr("Enable restarting from menu")
                description:    qsTr("Enable starting a new game directly from the game's drop down menu. This does make it easier to abandon games.")
                automaticCheck: false
                checked:        allowNewGame.value
                onClicked:      allowNewGame.value = !checked
            }

            SectionHeader {
                text: qsTr("Info")
            }

            Label {
                text: qsTr("Written by Claude Opus 4.7")
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
            }
            Label {
                text: qsTr("Source code on github")
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
            }
            LinkedLabel {
                text: "https://github.com/ThijssjihT/Topscore"
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
            }
        }
    }
}
