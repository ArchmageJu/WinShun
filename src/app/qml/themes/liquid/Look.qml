import QtQuick
import WinShun
import "../fluent" as Fluent

// Opaline-aligned liquid glass: single native Acrylic backdrop with monochrome
// Aurora ink, balanced light/dark frosted glass opacity, luminous floating rows,
// and subtle specular glass refraction rims.
QtObject {
    id: root

    readonly property string name: "liquid"
    readonly property bool dark: SystemTheme.dark
    readonly property bool backdrop: SystemTheme.backdrop && SystemTheme.materials
    readonly property bool backdropCapable: true
    readonly property bool animations: SystemTheme.animations
    readonly property bool dwmEdge: SystemTheme.nativeWindowBorder
    readonly property real windowRadius: SystemTheme.roundedCorners && SystemTheme.nativeWindowBorder ? 8 : 0
    function r(v: real): real { return SystemTheme.roundedCorners ? v : 0 }
    function pill(size: real): real { return r(size / 2) }
    function edge(dpr: real): real { return Math.max(1, Math.round(dpr)) / dpr }
    function hair(dpr: real): real { return 1 / Math.max(1, dpr) }

    // Opaline Monochrome + Aurora accent palette (accentText stays #FFFFFF globally
    // so every host badge, button and danger fill retains WCAG >= 4.5:1 contrast).
    readonly property color accent: dark ? "#EAECEF" : "#1D2025"
    readonly property color accentFill: dark ? "#4B515B" : "#1D2025"
    readonly property color accentLine: dark ? "#EAECEF" : "#1D2025"
    readonly property color accentText: "#FFFFFF"
    readonly property color accentTint: dark ? Qt.rgba(0.92, 0.93, 0.94, 0.16) : Qt.rgba(0.114, 0.125, 0.145, 0.10)
    readonly property color caret: accentLine
    readonly property color matchColor: dark ? "#FFFFFF" : "#14171C"
    readonly property int matchWeight: Font.Bold
    readonly property color clipLinkInk: dark ? "#6CB8FF" : "#1C6DD0"
    readonly property color switchOn: dark ? "#54D67C" : "#657F50"

    // Exact Opaline light (#E8E9EB) & dark (#141416) neutral glass base & ink.
    readonly property color background: dark ? "#141416" : "#E8E9EB"
    readonly property color page: background
    readonly property color text: dark ? "#FAFBFE" : "#22262E"
    readonly property color subtext: dark ? "#D4DAE6" : "#4E5460"
    readonly property color faint: dark ? "#A6AFBF" : "#656B78"
    // The midpoint (50) aligns both light and dark simultaneously to Opaline Medium glass.
    function backgroundAlpha(base: real): real {
        const amount = SystemTheme.glassTransparency / 100
        return amount <= 0.5 ? 1 - (1 - base) * amount * 2 : base * (1 - amount) * 2
    }
    function surfaceAlpha(base: real): real {
        const amount = SystemTheme.glassClarity / 100
        return amount <= 0.5 ? base * (0.65 + 0.7 * amount) : base + (1 - base) * (amount - 0.5) * 2
    }
    // One sheet of glass: the search row, the status bar and a view beside the
    // rows are the window's own, a hairline apart.
    readonly property color layer: "transparent"
    readonly property bool paneClear: true
    readonly property color layerEdge: dark ? Qt.rgba(1, 1, 1, 0.12) : Qt.rgba(0, 0, 0, 0.08)
    readonly property color divider: dark ? Qt.rgba(1, 1, 1, 0.13) : Qt.rgba(0, 0, 0, 0.09)
    readonly property color windowEdge: dark ? "#464952" : "#C5C8CE"
    readonly property color hover: dark ? Qt.rgba(1, 1, 1, 0.07) : Qt.rgba(0.11, 0.13, 0.16, 0.045)
    readonly property color pressed: dark ? Qt.rgba(1, 1, 1, 0.11) : Qt.rgba(0.11, 0.13, 0.16, 0.08)
    // Neutral monochrome selection for tiles, chips and navigation (passes CIELAB dE checks).
    readonly property color selection: dark ? Qt.rgba(1, 1, 1, 0.20) : Qt.rgba(0.11, 0.13, 0.16, 0.12)
    // Floating glass list rows (Opaline Light luminous white card / Dark frosted glass card).
    readonly property color rowSelected: dark ? Qt.rgba(1, 1, 1, 0.21) : Qt.rgba(1, 1, 1, 0.90)
    readonly property color rowSelectedEdge: dark ? Qt.rgba(1, 1, 1, 0.24) : Qt.rgba(0, 0, 0, 0.18)
    readonly property color rowHover: dark ? Qt.rgba(1, 1, 1, 0.08) : Qt.rgba(1, 1, 1, 0.56)
    readonly property color navHover: hover
    readonly property color navSelected: selection
    readonly property color track: dark ? Qt.rgba(1, 1, 1, 0.14) : Qt.rgba(0, 0, 0, 0.09)
    readonly property color tagFill: dark ? Qt.rgba(1, 1, 1, 0.11) : Qt.rgba(0.11, 0.13, 0.16, 0.07)
    readonly property color chipRest: dark ? Qt.rgba(1, 1, 1, 0.14) : Qt.rgba(0.11, 0.13, 0.16, 0.085)
    readonly property color chipActive: control
    readonly property color chipHover: controlHover
    readonly property color chipBorder: controlBorder
    readonly property color keyEdge: controlBorder

    readonly property color control: backdrop ? (dark ? Qt.rgba(1, 1, 1, 0.12) : Qt.rgba(1, 1, 1, 0.74))
                                              : dark ? "#2E3036" : "#FFFFFF"
    readonly property color controlHover: backdrop ? (dark ? Qt.rgba(1, 1, 1, 0.18) : Qt.rgba(1, 1, 1, 0.88))
                                                   : dark ? "#383B42" : "#F8F9FA"
    readonly property color controlPressed: backdrop ? (dark ? Qt.rgba(1, 1, 1, 0.07) : Qt.rgba(1, 1, 1, 0.50))
                                                     : dark ? "#24262B" : "#ECEEF0"
    readonly property color controlBorder: dark ? Qt.rgba(1, 1, 1, 0.16) : Qt.rgba(0, 0, 0, 0.12)
    readonly property color inputFocused: backdrop ? (dark ? Qt.rgba(0.11, 0.11, 0.13, 0.78) : Qt.rgba(1, 1, 1, 0.90))
                                                   : dark ? "#1E2024" : "#FFFFFF"
    readonly property color cardFill: backdrop ? (dark ? Qt.rgba(0.22, 0.23, 0.25, surfaceAlpha(0.46)) : Qt.rgba(1, 1, 1, surfaceAlpha(0.68)))
                                             : dark ? "#26282C" : "#FFFFFF"
    readonly property color cardFillHover: backdrop ? (dark ? Qt.rgba(0.27, 0.28, 0.31, surfaceAlpha(0.56)) : Qt.rgba(1, 1, 1, surfaceAlpha(0.84)))
                                                    : dark ? "#2F3238" : "#F8F9FB"
    readonly property color cardBorder: dark ? Qt.rgba(1, 1, 1, 0.16) : Qt.rgba(0, 0, 0, 0.08)
    // Menus need an opaque reading surface, including when over dense text.
    readonly property color menuBackground: dark ? "#222428" : "#F7F8FA"
    readonly property color menuHover: dark ? "#32353B" : "#EAECEF"
    readonly property color menuEdge: controlBorder
    readonly property color menuShadow: Qt.rgba(0, 0, 0, dark ? 0.34 : 0.16)
    readonly property int menuShadowSpread: 8

    // Opaline Medium glass tints: cool ice mist in light (0.50 over Acrylic),
    // deep cool obsidian in dark (0.62 over Acrylic).
    readonly property color windowTint: dark ? Qt.rgba(0.078, 0.078, 0.086, backgroundAlpha(0.62))
                                             : Qt.rgba(0.910, 0.914, 0.922, backgroundAlpha(0.50))
    // Opaline fill_liquid_glass_panel optical rim & top sheen.
    readonly property color glassSheenTop: dark ? Qt.rgba(1, 1, 1, 0.025) : Qt.rgba(1, 1, 1, 0.05)
    readonly property color glassRimTop: dark ? Qt.rgba(1, 1, 1, 0.30) : Qt.rgba(1, 1, 1, 0.72)
    readonly property color glassRimMid: dark ? Qt.rgba(1, 1, 1, 0.12) : Qt.rgba(1, 1, 1, 0.30)

    readonly property color danger: dark ? "#FFABB3" : "#B4232F"
    readonly property color dangerFill: "#B4232F"
    readonly property string iconFont: SystemTheme.iconFont
    // A Text's font for one of its glyphs, `pixels` high: that font alone,
    // never merged with another (SystemTheme.glyphFont).
    function glyphFont(pixels: int): font { return SystemTheme.glyphFont(iconFont, 0, pixels) }

    readonly property real cardRadius: r(12)
    readonly property real largeCardRadius: r(14)
    readonly property real insetCardRadius: r(8)
    readonly property real cardFocusRadius: r(15)
    readonly property real controlRadius: r(7)
    readonly property real chipRadius: controlRadius // chipSurface and the keys beside it: no capsule
    readonly property real largeControlRadius: r(9)
    readonly property real smallControlRadius: r(5)
    readonly property real lineRadius: r(1)
    readonly property real menuRadius: r(8)
    readonly property real menuItemRadius: r(5)
    readonly property real rowRadius: r(10)
    readonly property real fieldInset: 0
    readonly property real fieldRadius: r(5)
    function fieldKeyInsetAt(dpr: real): real { return edge(dpr) * 4 }
    readonly property real rowInset: 6
    readonly property real pageTabsInset: -12
    readonly property real checkSize: 18
    readonly property int animFast: animations ? 100 : 0
    readonly property int animMove: animations ? 160 : 0

    readonly property Component windowFrame: Component { WindowBody { look: root } }
    readonly property Component searchField: Component { SearchField { look: root } }
    readonly property Component inputField: Component { InputField { look: root } }
    readonly property Component keySurface: Component { KeySurface { look: root } }
    readonly property Component segmented: Component { Segmented { look: root } }
    readonly property Component chipSurface: Component { ChipSurface { look: root } }
    readonly property Component rowHighlight: Component { RowHighlight { look: root } }
    readonly property Component menuFrame: Component { MenuFrame { look: root } }
    readonly property Component card: Component { CardSurface { look: root } }
    readonly property Component toggle: Component { Toggle { look: root } }
    readonly property Component keyHint: Component { Fluent.HintCap { look: root } }
    readonly property Component separator: Component { Fluent.Separator { look: root } }
    readonly property Component scrollBar: Component { Fluent.ScrollThumb { look: root } }
}
