import QtQuick

Rectangle {
    id: body

    property QtObject look: null
    property string paint: "back"
    property color fill: "transparent"
    property bool active: true
    property bool maximized: false
    property real dpr: 1
    readonly property real hair: 1 / Math.max(1, dpr)
    readonly property bool glassOn: paint === "back" && look !== null && look.backdrop

    // DWM alone owns the outside edge, shadow and corner clipping.
    visible: paint === "back" && look !== null
    color: glassOn ? look.windowTint : "transparent"

    // Subtle Opaline top specular sheen (<= 0.05 alpha) for glass depth.
    Rectangle {
        visible: body.glassOn && !body.maximized && body.height > 12
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: Math.min(parent.height, Math.max(10, Math.min(48, parent.height * 0.22)))
        radius: 0
        gradient: Gradient {
            GradientStop { position: 0.0; color: body.look ? body.look.glassSheenTop : "transparent" }
            GradientStop { position: 1.0; color: "transparent" }
        }
    }

    // Opaline inner 1px refraction rim inside the DWM frame.
    Rectangle {
        visible: body.glassOn && !body.maximized && body.width > 4 && body.height > 4
        anchors.fill: parent
        color: "transparent"
        radius: body.look ? body.look.windowRadius : 0
        antialiasing: radius > 0
        border.width: body.hair
        border.color: body.look ? body.look.glassRimMid : "transparent"
    }

    // Crisp top specular highlight line matching Opaline fill_liquid_glass_panel.
    Rectangle {
        readonly property real insetX: body.look ? body.look.windowRadius : 0
        visible: body.glassOn && !body.maximized && body.width > 24
        x: insetX
        y: body.hair
        width: Math.max(0, body.width - insetX * 2)
        height: body.hair
        radius: 0
        color: body.look ? body.look.glassRimTop : "transparent"
    }
}
