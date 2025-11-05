import QtQuick 6.7
import QtQuick.Controls 6.7

ApplicationWindow {
    id: window
    width: 400
    height: 300
    visible: true

    Rectangle {
        id: rect
        width: parent.width
        height: parent.height
        color: "lightgray"

        Button {
            id: btn
            text: "Click me"
            anchors.centerIn: parent
            onClicked: {
                console.log("Button clicked — emitting signal")
                myObject.mySignal("Hello QML!")
            }
        }

        // Our custom object that emits a signal
        MyObject {
            id: myObject
        }

        // Here we connect to the signal
        Connections {
            target: myObject
            function onMySignal(message) {
                console.log("Signal received:", message)
            }
        }
    }
}
