import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0
import "pages"

ApplicationWindow {
    property alias scoreStore:  theStore
    property alias remorseTime: remorseTimeValue
    property alias allowNewGame:allowNewGameValue
    property alias extraBonus:  extraBonusValue
    property alias jokerRules:  jokerRulesValue

    ScoreStore { id: theStore }

    ConfigurationValue {
        id:             remorseTimeValue
        key:            "/apps/harbour-topscore/remorseTime"
        defaultValue:   3000
    }
    ConfigurationValue {
        id:             allowNewGameValue
        key:            "/apps/harbour-topscore/allowNewGame"
        defaultValue:   false
    }
    ConfigurationValue {
        id:             extraBonusValue
        key:            "/apps/harbour-topscore/extraBonus"
        defaultValue:   false
    }
    ConfigurationValue {
        id:             jokerRulesValue
        key:            "/apps/harbour-topscore/jokerRules"
        defaultValue:   false
    }

    initialPage: Component { Topscore { } }
    cover: Qt.resolvedUrl("cover/CoverPage.qml")
    allowedOrientations: defaultAllowedOrientations
}
