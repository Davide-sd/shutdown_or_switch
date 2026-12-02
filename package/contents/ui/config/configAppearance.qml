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
    property alias cfg_iconShutDown: icon.text

    Kirigami.FormLayout {

        RowLayout {
            Kirigami.FormData.label: i18nc("@title:label", "Icon:")

            QtControls.TextField {
                id: icon
                implicitWidth: 300
            }

            QtControls.Button {
                icon.name: "folder"
                onClicked: {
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
            cfg_icon = iconName;
        }
    }
}
