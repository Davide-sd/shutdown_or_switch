/*
 * SPDX-FileCopyrightText: 2026 Davide Sandonà <sandona.davide@gmail.com>
 *
 * SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

import QtQuick 2.15
import QtQuick.Controls 2.15 as QtControls
import QtQuick.Layouts
import QtQuick.Dialogs

import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM
import org.kde.iconthemes as KIconThemes

KCM.SimpleKCM {
    property alias cfg_icon: iconWidgetText.text
    property alias cfg_iconNewSession: iconNewSessionText.text
    property alias cfg_iconLockScreen: iconLockScreenText.text
    property alias cfg_iconLogOut: iconLogOutText.text
    property alias cfg_iconShutDown: iconShutDownText.text
    property alias cfg_iconReboot: iconRebootText.text
    property alias cfg_iconSuspend: iconSuspendText.text
    property alias cfg_iconTurnOffDisplay: iconTurnOffDisplayText.text
    property alias cfg_iconSuspendThenHibernate: iconSuspendThenHibernateText.text
    property alias cfg_iconHibernate: iconHibernateText.text

    // this allows to use only one KIconThemes.IconDialog
    property var currentIconField: null


    ColumnLayout {
        spacing: Kirigami.Units.smallSpacing

        QtControls.Label {
            text: i18n("Type the name of the icons to be used or use the file dialog to select custom icons:")
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            horizontalAlignment: Text.AlignHCenter
        }

        Kirigami.FormLayout {

            Item {
                Kirigami.FormData.isSection: true
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Widget Icon:")

                QtControls.TextField {
                    id: iconWidgetText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconWidgetText;
                        iconDialog.open()
                    }
                }
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "New Session:")

                QtControls.TextField {
                    id: iconNewSessionText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconNewSessionText;
                        iconDialog.open()
                    }
                }
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Lock Screen:")

                QtControls.TextField {
                    id: iconLockScreenText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconLockScreenText;
                        iconDialog.open()
                    }
                }
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Log Out:")

                QtControls.TextField {
                    id: iconLogOutText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconLogOutText;
                        iconDialog.open()
                    }
                }
            }
            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Shut Down:")

                QtControls.TextField {
                    id: iconShutDownText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconShutDownText;
                        iconDialog.open()
                    }
                }
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Reboot:")

                QtControls.TextField {
                    id: iconRebootText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconRebootText;
                        iconDialog.open()
                    }
                }
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Suspend:")

                QtControls.TextField {
                    id: iconSuspendText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconSuspendText;
                        iconDialog.open()
                    }
                }
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Display:")

                QtControls.TextField {
                    id: iconTurnOffDisplayText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconTurnOffDisplayText;
                        iconDialog.open()
                    }
                }
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Suspend then Hibernate:")

                QtControls.TextField {
                    id: iconSuspendThenHibernateText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconSuspendThenHibernateText;
                        iconDialog.open()
                    }
                }
            }

            RowLayout {
                Kirigami.FormData.label: i18nc("@title:label", "Hibernate:")

                QtControls.TextField {
                    id: iconHibernateText
                    implicitWidth: 300
                }

                QtControls.Button {
                    icon.name: "folder"
                    onClicked: {
                        currentIconField = iconHibernateText;
                        iconDialog.open()
                    }
                }
            }

        }

        Item { // tighten layout
            Layout.fillHeight: true
        }

        KIconThemes.IconDialog {
            id: iconDialog

            onIconNameChanged: iconName => {
                // cfg_iconLockScreen = iconName;
                if (currentIconField) {
                    currentIconField.text = iconName;
                }
            }
        }
    }
}
