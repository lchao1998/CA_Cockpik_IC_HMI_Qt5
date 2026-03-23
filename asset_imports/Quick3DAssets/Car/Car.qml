import QtQuick 2.15
import QtQuick3D 1.15

Node {
    id: rootNode
    Model {
        id: car
        rotation: Qt.quaternion(0.707107, -0.707107, 0, 0)
        source: "meshes/car.mesh"

        DefaultMaterial {
            id: node14___Default_material
            lighting: DefaultMaterial.NoLighting
            diffuseMap: maps
            diffuseColor: "#ffffff"

            Texture {
                id: maps
                source: "qrc:/images/maps.png"
            }
        }
        materials: [
            node14___Default_material
        ]
    }
}
