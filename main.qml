import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("C05 - Fluid Elements")


    // Loader {
    //     x: 20
    //     y: 20
    //     source: "delegates/expanding.qml"
    // }

    Loader {
        x: 20
        y: 20
        source: "animation/AnimationExample.qml"
    }

}
