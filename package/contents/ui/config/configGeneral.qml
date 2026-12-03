/*
 * SPDX-FileCopyrightText: 2024 Davide Sandonà <sandona.davide@gmail.com>
 * SPDX-FileCopyrightText: 2015 Kai Uwe Broulik <kde@privat.broulik.de>
 *
 * SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

import QtQuick 2.15
import QtQuick.Controls 2.15 as QtControls
import QtQuick.Layouts
import QtQuick.Dialogs

import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    property bool cfg_showIcon
    property bool cfg_showName
    property bool cfg_showFullName
    property alias cfg_shutdownConfirmation: shutdownConfirmation.currentIndex
    property alias cfg_rebootConfirmation: rebootConfirmation.currentIndex
    property alias cfg_logoutConfirmation: logoutConfirmation.currentIndex
    property alias cfg_showNewSession: showNewSession.checked
    property alias cfg_showLockScreen: showLockScreen.checked
    property alias cfg_showLogOut: showLogOut.checked
    property alias cfg_showRestart: showRestart.checked
    property alias cfg_showShutdown: showShutdown.checked
    property alias cfg_showSuspend: showSuspend.checked
    property alias cfg_showTurnOffDisplays: showTurnOffDisplays.checked
    property alias cfg_showSuspendThenHibernate: showSuspendThenHibernate.checked
    property alias cfg_showHibernate: showHibernate.checked
    property alias cfg_showUsers: showUsers.checked
    property alias cfg_showText: showText.checked

    property bool cfg_showIconDefault
    property bool cfg_showNameDefault
    property bool cfg_showFullNameDefault
    property int cfg_shutdownConfirmationDefault
    property int cfg_rebootConfirmationDefault
    property int cfg_logoutConfirmationDefault
    property bool cfg_showNewSessionDefault
    property bool cfg_showLockScreenDefault
    property bool cfg_showLogOutDefault
    property bool cfg_showRestartDefault
    property bool cfg_showShutdownDefault
    property bool cfg_showSuspendDefault
    property bool cfg_showTurnOffDisplaysDefault
    property bool cfg_showSuspendThenHibernateDefault
    property bool cfg_showHibernateDefault
    property bool cfg_showUsersDefault
    property bool cfg_showTextDefault

    Kirigami.FormLayout {
        QtControls.ButtonGroup {
            id: nameGroup
        }

        QtControls.RadioButton {
            id: showFullNameRadio

            Kirigami.FormData.label: i18nc("@title:label", "Username style:")

            QtControls.ButtonGroup.group: nameGroup
            text: i18nc("@option:radio", "Full name (if available)")
            checked: cfg_showFullName
            onClicked: if (checked) cfg_showFullName = true;
        }

        QtControls.RadioButton {
            QtControls.ButtonGroup.group: nameGroup
            text: i18nc("@option:radio", "Login username")
            checked: !cfg_showFullName
            onClicked: if (checked) cfg_showFullName = false;
        }


        Item {
            Kirigami.FormData.isSection: true
        }


        QtControls.ButtonGroup {
            id: layoutGroup
        }

        QtControls.RadioButton {
            id: showOnlyNameRadio

            Kirigami.FormData.label: i18nc("@title:label", "Show:")

            QtControls.ButtonGroup.group: layoutGroup
            text: i18nc("@option:radio", "Name")
            checked: cfg_showName && !cfg_showIcon
            onClicked: {
                if (checked) {
                    cfg_showName = true;
                    cfg_showIcon = false;
                }
            }
        }

        QtControls.RadioButton {
            id: showOnlyFaceRadio

            QtControls.ButtonGroup.group: layoutGroup
            text: i18nc("@option:radio", "Icon")
            checked: !cfg_showName && cfg_showIcon
            onClicked: {
                if (checked) {
                    cfg_showName = false;
                    cfg_showIcon = true;
                }
            }
        }

        QtControls.RadioButton {
            id: showBothRadio

            QtControls.ButtonGroup.group: layoutGroup
            text: i18nc("@option:radio", "Icon and Name")
            checked: cfg_showName && cfg_showIcon
            onClicked: {
                if (checked) {
                    cfg_showName = true;
                    cfg_showIcon = true;
                }
            }
        }

        Item {
            Kirigami.FormData.isSection: true
        }


        QtControls.CheckBox {
            Kirigami.FormData.label: i18nc("@title:label", "Menu Entries:")
            id: showUsers
            text: i18nc("@option:check", "Users")
        }

        QtControls.CheckBox {
            id: showNewSession
            text: i18nc("@option:check", "New Session")
        }

        QtControls.CheckBox {
            id: showLockScreen
            text: i18nc("@option:check", "Lock Screen")
        }

        QtControls.CheckBox {
            id: showLogOut
            text: i18nc("@option:check", "Log Out")
        }

        QtControls.CheckBox {
            id: showRestart
            text: i18nc("@option:check", "Restart")
        }

        QtControls.CheckBox {
            id: showShutdown
            text: i18nc("@option:check", "Shutdown")
        }

        QtControls.CheckBox {
            id: showSuspend
            text: i18nc("@option:check", "Suspend")
        }

        QtControls.CheckBox {
            id: showTurnOffDisplays
            text: i18nc("@option:check", "Turn Off Displays")
        }

        QtControls.CheckBox {
            id: showSuspendThenHibernate
            text: i18nc("@option:check", "Suspend then Hibernate")
        }

        QtControls.CheckBox {
            id: showHibernate
            text: i18nc("@option:check", "Hibernate")
        }

        QtControls.CheckBox {
            Kirigami.FormData.label: i18nc("@title:label", "Show text on Menu Entries:")
            id: showText
            text: ""
        }

        Item {
            Kirigami.FormData.isSection: true
        }

        QtControls.ComboBox {
            Kirigami.FormData.label: i18nc("@title:label", "Confirmation on Shutdown:")
            id: shutdownConfirmation
            model: ["Follow System", "Don't ask", "Always ask"]
            currentIndex: 1
        }

        QtControls.ComboBox {
            Kirigami.FormData.label: i18nc("@title:label", "Confirmation on Reboot:")
            id: rebootConfirmation
            model: ["Follow System", "Don't ask", "Always ask"]
            currentIndex: 1
        }

        QtControls.ComboBox {
            Kirigami.FormData.label: i18nc("@title:label", "Confirmation on Logout:")
            id: logoutConfirmation
            model: ["Follow System", "Don't ask", "Always ask"]
            currentIndex: 1
        }

        Item {
            Kirigami.FormData.isSection: true
        }

        QtControls.Button {
            text: i18n("Restore Defaults")
            icon.name: "edit-undo"

            onClicked: {
                cfg_showIcon = cfg_showIconDefault
                cfg_showName = cfg_showNameDefault
                cfg_showFullName = cfg_showFullNameDefault
                cfg_shutdownConfirmation = cfg_shutdownConfirmationDefault
                cfg_rebootConfirmation = cfg_rebootConfirmationDefault
                cfg_logoutConfirmation = cfg_logoutConfirmationDefault
                cfg_showNewSession = cfg_showNewSessionDefault
                cfg_showLockScreen = cfg_showLockScreenDefault
                cfg_showLogOut = cfg_showLogOutDefault
                cfg_showRestart = cfg_showRestartDefault
                cfg_showShutdown = cfg_showShutdownDefault
                cfg_showSuspend = cfg_showSuspendDefault
                cfg_showTurnOffDisplays = cfg_showTurnOffDisplaysDefault
                cfg_showSuspendThenHibernate = cfg_showSuspendThenHibernateDefault
                cfg_showHibernate = cfg_showHibernateDefault
                cfg_showUsers = cfg_showUsersDefault
                cfg_showText = cfg_showTextDefault
            }
        }

    }
}
