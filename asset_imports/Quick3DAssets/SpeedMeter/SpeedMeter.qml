import QtQuick 2.15
import QtQuick3D 1.15

Node {
    id: rootNode
    property real speedValue: 0
    Node {
        id: speedMeter
        x: 1.10847
        y: 1.95
        eulerRotation.z: 30.87
        eulerRotation.y: 22.73
        eulerRotation.x: -21.82
        z: 0.7
        scale.y: 1

        Model {
            id: speedMeter_Bar_Bg
            x: 0
            y: 0
            source: "meshes/speedMeter_Bar.mesh"
            z: 0
            eulerRotation.z: -40
            materials: [
                material__27_material
            ]
        }

        Model {
            id: speedMeter_Bg
            x: 0
            y: 0
            source: "meshes/speedMeter_Bg.mesh"
            z: 0
            materials: material__26sf_material
        }


        Model {
            id: speedMeter_Bar_Fg
            source: "meshes/speedMeter_Bar.mesh"
            eulerRotation.z: -40
            materials: [
                material__27_material1
            ]
        }

    }

    Node {
        id: __materialLibrary__
        DefaultMaterial {
            id: material__27_material
            specularRoughness: 0.001
            emissiveColor: "#00000000"
            blendMode: DefaultMaterial.SourceOver
            Texture {
                id: progress_Bg
                source: "../../../images/progress_Bg.png"
                tilingModeVertical: Texture.Repeat
                tilingModeHorizontal: Texture.Repeat
            }
            diffuseColor: "#ffffff"
            diffuseMap: progress_Bg
            objectName: "material__27_material"
        }

        DefaultMaterial {
            id: material__26sf_material
            opacity: 1
            specularRoughness: 0.001
            blendMode: DefaultMaterial.SourceOver
            Texture {
                id: speed_Bg
                source: "../../../images/Speed_Bg.png"
                tilingModeVertical: Texture.Repeat
                tilingModeHorizontal: Texture.Repeat
            }
            diffuseColor: "#ffffff"
            diffuseMap: speed_Bg
            objectName: "material__26sf_material"
        }

        DefaultMaterial {
            id: material__27_material1
            specularRoughness: 0.001
            diffuseMap: progress_Fg
            Texture {
                id: progress_Fg
                source: "../../../images/progress_Fg.png"
                positionV: 0.8 - (rootNode.speedValue / 180) * 0.6
                tilingModeHorizontal: Texture.Repeat
                tilingModeVertical: Texture.ClampToEdge
            }
            diffuseColor: "#ffffff"
            objectName: "material__27_material1"
        }

    }
}
