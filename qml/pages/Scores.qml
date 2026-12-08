import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id:                     page
    allowedOrientations:    Orientation.All

    property int            justFinishedScore: -1
    property int            justFinishedRank:  -1

    property var            topList: []

    Component.onCompleted:  topList = scoreStore.topScores(10)

    RemorsePopup { id: newGameRemorse }

    SilicaListView {
        anchors.fill:   parent
        model:          topList

        PullDownMenu {
            MenuItem {
                text:       qsTr("New game")
                onClicked: {
                    var start = function() {
                        pageStack.replaceAbove(null, Qt.resolvedUrl("Topscore.qml"))
                    }
                    if (justFinishedScore < 0 && scoreStore.currentTotal > 0)
                        newGameRemorse.execute(qsTr("Restarting"), start, remorseTime.value)
                    else
                        start()
                }
            }
        }

        header: Column {
            width:      page.width
            spacing:    Theme.paddingMedium

            PageHeader { title: qsTr("Top scores") }

            Item {
                visible:    justFinishedScore >= 0
                width:      parent.width
                height:     finishedCol.height + 2 * Theme.paddingLarge

                Column {
                    id:                 finishedCol
                    anchors.centerIn:   parent
                    spacing:            Theme.paddingSmall

                    Label {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text:   qsTr("Your score")
                        color:  Theme.secondaryHighlightColor
                    }
                    Label {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text:           justFinishedScore
                        font.pixelSize: Theme.fontSizeHuge
                        color:          Theme.highlightColor
                    }
                    Label {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text:   qsTr("Rank %1").arg(justFinishedRank)
                        color:  Theme.secondaryHighlightColor
                    }
                }
            }

            SectionHeader {
                visible: topList.length > 0
                text:    qsTr("Best of all time")
            }
        }

        delegate: ListItem {
            contentHeight:  Theme.itemSizeSmall
            width:          page.width

            Label {
                id:                     rankLbl
                anchors.left:           parent.left
                anchors.leftMargin:     Theme.horizontalPageMargin
                anchors.verticalCenter: parent.verticalCenter
                width:                  Theme.itemSizeExtraSmall
                horizontalAlignment:    Text.AlignRight
                text:                   (index + 1) + "."
                color:                  Theme.secondaryColor
            }
            Label {
                anchors.left:           rankLbl.right
                anchors.leftMargin:     Theme.paddingLarge
                anchors.verticalCenter: parent.verticalCenter
                text:                   modelData.score
                color:                  Theme.primaryColor
            }
            Label {
                anchors.right:          parent.right
                anchors.rightMargin:    Theme.horizontalPageMargin
                anchors.verticalCenter: parent.verticalCenter
                text:                   new Date(modelData.date)
                                            .toLocaleDateString(
                                                Qt.locale(),
                                                Locale.ShortFormat)
                color:                  Theme.secondaryColor
            }
        }
    }
}
