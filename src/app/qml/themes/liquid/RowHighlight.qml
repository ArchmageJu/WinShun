import QtQuick

// Opaline-aligned floating glass row: luminous white card with crisp hairline
// border in light mode, translucent frosted glass card with subtle rim in dark
// mode, without a colored left accent bar.
Rectangle {
    id: part

    property QtObject look: null
    property bool selected: false
    property bool hovered: false
    property bool current: false
    property bool pressed: false
    property string role
    property real dpr: 1
    readonly property bool menu: role === "menu"
    readonly property bool activeRow: !menu && (selected || current)
    readonly property real hair: 1 / Math.max(1, dpr)

    radius: !look ? 0 : menu ? look.menuItemRadius : look.rowRadius
    antialiasing: radius > 0
    color: !look ? "transparent"
         : pressed ? look.pressed
         : activeRow ? look.rowSelected
         : menu && (selected || hovered) ? look.menuHover
         : hovered ? look.rowHover
         : "transparent"
    border.width: activeRow ? hair : 0
    border.color: look && activeRow ? look.rowSelectedEdge : "transparent"
}
