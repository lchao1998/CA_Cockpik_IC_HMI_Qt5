import QtQuick 2.15
import QtQuick3D 1.15

Node {
    id: rootNode
    property real tachoValue: 0
    Node {
        id: tachSpeedMeter
        x: -1.1427
        y: 1.87371
        z: 0.6288
        rotation: Qt.quaternion(0.936355, -0.133453, -0.243229, -0.215103)
        scale.z: 1
        Model {
            id: tachSpeedMeter_Bar_Bg
            source: "meshes/tachMeter_Bar.mesh"
            eulerRotation.z: 40

            DefaultMaterial {
                id: material__27_material
                diffuseMap: progress_Bg
                diffuseColor: "#ffffff"

                Texture {
                    id: progress_Bg
                    source: "qrc:/images/progress_Bg.png"
                }
            }
            materials: [
                material__27_material
            ]
        }
        Model {
            id: tachSpeedMeter_Bg
            source: "meshes/tachMeter_Bg.mesh"

            DefaultMaterial {
                id: material__26_material
                diffuseMap: tachSpeed_Bg
                diffuseColor: "#ffffff"

                Texture {
                    id: tachSpeed_Bg
                    source: "qrc:/images/TachSpeed_Bg.png"
                }
            }
            materials: [
                material__26_material
            ]
        }

        Model {
            id: tachSpeedMeter_Bar_Fg
            source: "meshes/tachMeter_Bar.mesh"
            eulerRotation.z: 40
            materials: [
                        material__27_material1
            ]
            DefaultMaterial {
                id: material__27_material1
                diffuseMap: progress_Fg
                diffuseColor: "#ffffff"

                Texture {
                    id: progress_Fg
                    source: "qrc:/images/progress_Fg.png"
                    positionV: 0.8 - (rootNode.tachoValue / 5.5) * 0.6
                    tilingModeVertical: Texture.ClampToEdge
                    Behavior on positionV { SmoothedAnimation { velocity: 1.6 } }
                }
            }
        }
    }
}

