import QtQuick
import qs.config
import qs.utils
import qs.services

Item {
    id: root
    readonly property bool isAnalog: true
    anchors.margins: Settings.map.clockMargins
    implicitWidth: isAnalog ? analogClock.width : digitalClock.width // TODO make setting
    implicitHeight: isAnalog ? analogClock.height : digitalClock.height // TODO make setting

    Item {
        id: digitalClock
        opacity: Settings.map.clockOpacity
        visible: !root.isAnalog

        width: timeText.implicitWidth
        height: timeText.implicitHeight

        Text {
            id: timeText

            anchors.centerIn: parent
            text: Time.format("hh:mm ap").slice(0, 5)
            color: Settings.map.clockColor
            font.family: Style.font.family.clock
            font.pointSize: Style.font.size.huge
        }

        StyledText {
            id: dateText
            anchors.left: timeText.left
            anchors.top: timeText.bottom
            text: Time.format("dddd, MMM d")
            color: Settings.map.clockColor
            font.family: Style.font.family.clock
            font.pointSize: Style.font.size.extraLarge
        }
    }

    // TODO: remove magic numbersish things
    Rectangle {
        id: analogClock
        visible: root.isAnalog
        width: 300
        height: width
        radius: width * 0.36

        color: Style.color.base.surface0

        Rectangle {
            height: 10
            width: 10
            anchors.centerIn: parent
            // color: "transparent"
            color: "red"
            radius: 5
        }

        Rectangle { 
            id: minuteHand
            width: parent.width * 0.4
            height: 10
            radius: 5
            color: Style.color.base.subtext

            property real distFromCenter: 0.184

            rotation: -90 + (Time.minutes / 60) * 360

            x: ((parent.width - width) / 2) + (Math.cos(rotation * Math.PI / 180) * distFromCenter * parent.width)
            y: ((parent.height - height) / 2) + (Math.sin(rotation * Math.PI / 180) * distFromCenter * parent.height)
        }

        Rectangle { 
            id: hourHand
            width: parent.width * 0.3
            height: 10
            radius: 5
            color: Style.color.base.text

            property real distFromCenter: 0.133

            rotation: -90 + ((Time.hours % 12) / 12) * 360

            x: ((parent.width - width) / 2) + (Math.cos(rotation * Math.PI / 180) * distFromCenter * parent.width)
            y: ((parent.height - height) / 2) + (Math.sin(rotation * Math.PI / 180) * distFromCenter * parent.height)
        }
    }
}
