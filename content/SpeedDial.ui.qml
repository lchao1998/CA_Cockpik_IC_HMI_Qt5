import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick3D 1.15
import Quick3DAssets.SpeedMeter 1.0

Rectangle {
    id: root
    width: 546
    height: 546
    color: "#00ffffff"
    border.color: "#00000000"
    layer.format: ShaderEffectSource.Alpha

    View3D {
        id: view3D
        anchors.fill: parent
        layer.format: ShaderEffectSource.Alpha
        focus: false
        environment: sceneEnvironment
        SceneEnvironment {
            id: sceneEnvironment
            clearColor: "#000000"
            antialiasingQuality: SceneEnvironment.High
            antialiasingMode: SceneEnvironment.MSAA
        }

        Node {
            id: scene
            DirectionalLight {
                id: directionalLight
                color: "#ffffff"
                ambientColor: "#000000"
            }

            PerspectiveCamera {
                id: camera
                z: 15
            }

            SpeedMeter {
                id: speedMeter
                eulerRotation.x: 0
                speedValue: gaugedatamodel.gauge_ESP_VehicleSpeed
            }
        }
    }

    Image {
        id: left_line
        x: 0
        y: 0
        source: "qrc:/images/left_line.png"
        layer.format: ShaderEffectSource.Alpha
        fillMode: Image.PreserveAspectFit
    }

    Item {
        id: __materialLibrary__
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.5;height:0;width:0}D{i:6}
}
##^##*/

