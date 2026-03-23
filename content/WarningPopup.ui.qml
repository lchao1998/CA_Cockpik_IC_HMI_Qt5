import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: root
    width: 540
    height: 88

    Image {
        id: pop_bg
        x: 0
        y: 0
        source: "qrc:/images//warning/pop_bg.png"
        fillMode: Image.PreserveAspectFit
    }

    Image {
        id: warning_icon
        width: 56
        height: 56
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        source: warningdatamodel.warning_icon
        anchors.leftMargin: 35
        fillMode: Image.PreserveAspectFit
    }

    Item {
        id: text_range
        anchors.left: warning_icon.right
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom

        Text {
            id: warning_message
            color: "#ee2121"
            text: warningdatamodel.warning_message
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 32
            anchors.horizontalCenterOffset: -10
            anchors.horizontalCenter: parent.horizontalCenter
            font.family: "Source Han Sans CN Normal"
        }
    }
}
