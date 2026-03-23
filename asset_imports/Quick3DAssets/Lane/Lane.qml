import QtQuick 2.15
import QtQuick3D 1.15
import QtQuick.Timeline 1.0

Node {
    id: rootNode
    property bool running: false
    Node {
        id: lane
        eulerRotation.z: 0
        eulerRotation.y: 0
        eulerRotation.x: 0
        Model {
            id: lane_1
            x: 2.67457e-05
            y: 0
            source: "meshes/lane001.mesh"
            eulerRotation.z: 0
            eulerRotation.y: 0
            eulerRotation.x: 0
            materials: [
                material__442_material
            ]
        }
        Model {
            id: lane_Outside
            x: 2.67457e-05
            y: 0
            source: "meshes/lane_Outside.mesh"
            eulerRotation.z: 0
            eulerRotation.y: 0
            eulerRotation.x: 0
            materials: [
                material__442_material
            ]
        }
    }

    Timeline {
        id: move
        enabled: rootNode.running
        animations: [
            TimelineAnimation {
                id: moveAnimation
                running: rootNode.running
                loops: -1
                duration: 2000
                to: 1000
                from: 0
            }
        ]
        endFrame: 1000
        startFrame: 0

        KeyframeGroup {
            target: lane1
            property: "positionV"
            Keyframe {
                value: 1
                frame: 1000
            }
        }
    }

    Node {
        id: __materialLibrary__
        DefaultMaterial {
            id: material__442_material
            diffuseColor: "#ffffff"
            diffuseMap: lane1
            lighting: DefaultMaterial.NoLighting
            Texture {
                id: lane1
                source: "qrc:/images//Lane.png"
                tilingModeVertical: Texture.Repeat
                tilingModeHorizontal: Texture.Repeat
            }

            Texture {
                id: lane_inside_mask
                source: "qrc:/images//Lane_inside_mask.png"
                tilingModeVertical: Texture.Repeat
                tilingModeHorizontal: Texture.Repeat
            }
            objectName: "material__442_material"
            opacityMap: lane_inside_mask
        }
    }
}

