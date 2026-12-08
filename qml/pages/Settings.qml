import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: settingsandinfo
    allowedOrientations: Orientation.All

    SilicaFlickable{
        anchors.fill: parent
        contentHeight: column.height
        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingMedium

            SectionHeader {
                text: qsTr("Settings")
            }

            Slider {
                id: remorsTime
                width: parent.width
                minimumValue: 0
                maximumValue: 6000
                value: 2500
                stepSize: 100
                label: qsTr("Time to commit scores")
                valueText: (value / 1000).toFixed(1) + " s"
                onReleased: remorseTimeConfig.value = value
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
