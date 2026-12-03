import QtQuick
import QtQuick.Controls as QtControls
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

RowLayout {
    id: this_row

    property string label
    property alias text: iconText.text
    property var iconDialog
    property var parentConfigPage

    Kirigami.FormData.label: label

    QtControls.TextField {
        id: iconText
        implicitWidth: 300
        Layout.fillWidth: true
    }

    QtControls.Button {
        icon.name: "folder"

        onClicked: {
            this_row.parentConfigPage.currentIconField = iconText;
            this_row.iconDialog.open();
        }
    }
}
