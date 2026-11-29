pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import Quickshell.Bluetooth
import qs.utils.bluetooth
import qs.config
import qs.services
import qs.utils

Item {
    id: root

    readonly property bool isActive: SwipeView.isCurrentItem
    readonly property var bAdapter: Bluetooth.defaultAdapter

    ListView {
        id: bluetoothList
        anchors.fill: parent

        spacing: Style.spacing.extraSmall

        model: GlobalStates.bluetoothActive ? root.bAdapter?.devices : []
        delegate: BluetoothItem {
            anchors.left: parent?.left
            anchors.right: parent?.right

            required property var modelData
            device: modelData
        }

        headerPositioning: ListView.OverlayHeader
        header: Rectangle {
            visible: GlobalStates.bluetoothActive == false
            anchors.left: parent?.left
            anchors.right: parent?.right
            implicitHeight: visible ? Style.size.noBluetoothHeight : 0

            color: Style.color.base.surface0
            radius: Style.rounding.small

            StyledText {
                anchors.centerIn: parent
                horizontalAlignment: Text.AlignHCenter

                text: Style.noBluetoothText
                color: Style.color.base.subtext
                font.pointSize: Style.font.size.normal
            }
        }

        footerPositioning: ListView.OverlayFooter
        footer: Item {
            anchors.right: parent.right
            anchors.left: parent.left
            implicitHeight: Style.size.statusPanelTabFooter

            z: 3

            Rectangle {
                id: footerBackground
                anchors.fill: parent
                color: Style.color.base.mantle
                radius: Style.rounding.normal
            }

            StyledText {
                anchors.left: parent.left
                anchors.verticalCenter: scanToggle.verticalCenter
                anchors.leftMargin: Style.spacing.normal

                text: `${root.bAdapter?.devices.values.length ?? "N/a"} devices`
            }

            ToggleButton {
                id: scanToggle
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                anchors.margins: Style.spacing.extraSmall

                active: root.bAdapter?.discovering ?? false
                function swap(): void {
                    if (root.bAdapter?.enabled)
                        root.bAdapter.discovering = !root.bAdapter.discovering;
                }

                inactiveColor: root.bAdapter?.enabled ? Style.color.base.surface0 : Style.color.base.crust
                activeColor: Style.color.accent.current
                iconInactiveColor: Style.color.base.text
                iconActiveColor: Style.color.base.base

                iconNameInactive: root.bAdapter?.enabled ? "bluetooth_searching" : "bluetooth_disabled"
                iconNameActive: "bluetooth_searching"
            }
        }
    }

    Component.onDestruction: {
        if (bAdapter?.enabled)
            bAdapter.discovering = false;
    }
}
