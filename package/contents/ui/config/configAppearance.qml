/*
 * SPDX-FileCopyrightText: 2026 Davide Sandonà <sandona.davide@gmail.com>
 *
 * SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

import QtQuick
import QtQuick.Controls as QtControls
import QtQuick.Layouts

import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM
import org.kde.iconthemes as KIconThemes

KCM.SimpleKCM {
    id: root

    property alias cfg_icon: iconWidget.text
    property alias cfg_iconNewSession: iconNewSession.text
    property alias cfg_iconLockScreen: iconLockScreen.text
    property alias cfg_iconLogOut: iconLogOut.text
    property alias cfg_iconShutDown: iconShutDown.text
    property alias cfg_iconReboot: iconReboot.text
    property alias cfg_iconSuspend: iconSuspend.text
    property alias cfg_iconTurnOffDisplay: iconTurnOffDisplay.text
    property alias cfg_iconSuspendThenHibernate: iconSuspendThenHibernate.text
    property alias cfg_iconHibernate: iconHibernate.text

    property string cfg_iconDefault
    property string cfg_iconNewSessionDefault
    property string cfg_iconLockScreenDefault
    property string cfg_iconLogOutDefault
    property string cfg_iconShutDownDefault
    property string cfg_iconRebootDefault
    property string cfg_iconSuspendDefault
    property string cfg_iconTurnOffDisplayDefault
    property string cfg_iconSuspendThenHibernateDefault
    property string cfg_iconHibernateDefault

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

            IconSelector {
                id: iconWidget
                label: i18nc("@title:label", "Widget Icon:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconNewSession
                label: i18nc("@title:label", "New Session:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconLockScreen
                label: i18nc("@title:label", "Lock Screen:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconLogOut
                label: i18nc("@title:label", "Log Out:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconShutDown
                label: i18nc("@title:label", "Shut Down:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconReboot
                label: i18nc("@title:label", "Reboot:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconSuspend
                label: i18nc("@title:label", "Suspend:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconTurnOffDisplay
                label: i18nc("@title:label", "Display:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconSuspendThenHibernate
                label: i18nc("@title:label", "Suspend then Hibernate:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            IconSelector {
                id: iconHibernate
                label: i18nc("@title:label", "Hibernate:")
                iconDialog: iconDialog
                parentConfigPage: root
            }

            Item {
                Kirigami.FormData.isSection: true
            }

            QtControls.Button {
                text: i18n("Restore Defaults")
                icon.name: "edit-undo"

                onClicked: {
                    cfg_icon = cfg_iconDefault
                    cfg_iconNewSession = cfg_iconNewSessionDefault
                    cfg_iconLockScreen = cfg_iconLockScreenDefault
                    cfg_iconLogOut = cfg_iconLogOutDefault
                    cfg_iconShutDown = cfg_iconShutDownDefault
                    cfg_iconReboot = cfg_iconRebootDefault
                    cfg_iconSuspend = cfg_iconSuspendDefault
                    cfg_iconTurnOffDisplay = cfg_iconTurnOffDisplayDefault
                    cfg_iconSuspendThenHibernate = cfg_iconSuspendThenHibernateDefault
                    cfg_iconHibernate = cfg_iconHibernateDefault
                }
            }
        }

        Item { // tighten layout
            Layout.fillHeight: true
        }

        KIconThemes.IconDialog {
            id: iconDialog

            onIconNameChanged: iconName => {
                if (currentIconField) {
                    currentIconField.text = iconName;
                }
            }
        }
    }
}
