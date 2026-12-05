pragma Singleton
import QtQuick
import Rnse

// Colours, fonts and sizes in one place. Registered as a singleton by the
// qmldir next to this file, so any QML in this directory can say Theme.accent.
//
// Accent colours are eyeballed from the manual's screenshots; see
// docs/DESIGN.md for which ones are confirmed.
QtObject {
    id: theme

    // Colors
    readonly property color bg: "#000000"
    readonly property color surface1: "#0e0e0e"
    readonly property color surface2: "#141414"
    readonly property color surface3: "#1a1a1a"
    readonly property color border1: "#1f1f1f"
    readonly property color border2: "#262626"
    readonly property color border3: "#2e2e2e"
    readonly property color border4: "#333333"
    readonly property color text1: "#ffffff"
    readonly property color text2: "#d4d4d4"
    readonly property color text3: "#a8a8a8"
    readonly property color text4: "#8a8a8a"
    readonly property color disabled: Qt.rgba(text1.r, text1.g, text1.b, 0.5)

    readonly property int barHeight: 48

    readonly property int panelVerticalPaddingPx: 40
    readonly property int panelHorizontalPaddingPx: 20

    readonly property var _orangeAccent: ({
            "base": "#ff6a13",
            "textOnBackground": "#ff8a45",
            "fill": "#2a1406",
            "arcRest": "#3a1a08",
            "textOnAccent": "#1a0800",
            "rowHighlightAlpha": 0.14
        })

    readonly property var _blueAccent: ({
            "base": "#27b4ec",
            "textOnBackground": "#8fd6f3",
            "fill": "#0f2a36",
            "arcRest": "#0d3a4c",
            "textOnAccent": "#00151f",
            "rowHighlightAlpha": 0.14
        })

    readonly property var _greenAccent: ({
            "base": "#66ff01",
            "textOnBackground": "#b8ff8f",
            "fill": "#132a05",
            "arcRest": "#1d4200",
            "textOnAccent": "#0b1a00",
            "rowHighlightAlpha": 0.12
        })

    readonly property var _redAccent: ({
            "base": "#fc0417",
            // TODO
            "textOnBackground": "#ff8a45",
            "fill": "#2a1406",
            "arcRest": "#3a1a08",
            "textOnAccent": "#1a0800",
            "rowHighlightAlpha": 0.14
        })

    readonly property var functionAccents: ({
            "radio": _orangeAccent,
            "media": _orangeAccent,
            "nav": _blueAccent,
            "info": _blueAccent,
            "name": _greenAccent,
            "tel": _greenAccent,
            "car": _redAccent
        })

    // Active function colours
    readonly property color accent: functionAccents[Ui.function].base || "#27b4ec"
    readonly property color accentTextOnBackground: functionAccents[Ui.function].textOnBackground
    readonly property color accentFill: functionAccents[Ui.function].fill
    readonly property color textOnAccent: functionAccents[Ui.function].textOnAccent
    readonly property color arcRest: functionAccents[Ui.function].arcRest

    readonly property color listItemHighlight: Qt.rgba(accent.r, accent.g, accent.b, functionAccents[Ui.function].rowHighlightAlpha)

    readonly property color background: "#000000"

    readonly property color textDim: "#8a8a8a"

    readonly property color tabIdle: "#4a4a4a"

    // Fonts (PLAN.md decision 9). Barlow (SIL OFL, fonts/OFL-Barlow.txt) is
    // bundled and is the default. Audi Sans is proprietary and never shipped:
    // if the user has put its files in fonts/, Python sets AppConfig.audiSans
    // (see fonts.py) and we prefer it. An empty FontLoader
    // source loads nothing and logs nothing, so machines without Audi Sans
    // start quietly.
    readonly property bool _wantAudiSans: AppConfig.audiSans

    // Audi Sans: each face carries its own family name, so regular and bold
    // are separate families.
    readonly property FontLoader _audiRoman: FontLoader {
        source: theme._wantAudiSans ? "fonts/AudiSans-Roman.ttf" : ""
    }
    readonly property FontLoader _audiBold: FontLoader {
        source: theme._wantAudiSans ? "fonts/AudiSans-Bold.ttf" : ""
    }
    readonly property bool usingAudiSans: _audiRoman.status === FontLoader.Ready && _audiBold.status === FontLoader.Ready

    // Barlow: four weights of one family "Barlow"; Qt picks the face from
    // font.weight (Font.Normal / Medium / DemiBold / Bold).
    readonly property FontLoader _barlowRegular: FontLoader {
        source: "fonts/Barlow-Regular.ttf"
    }
    readonly property FontLoader _barlowMedium: FontLoader {
        source: "fonts/Barlow-Medium.ttf"
    }
    readonly property FontLoader _barlowSemiBold: FontLoader {
        source: "fonts/Barlow-SemiBold.ttf"
    }
    readonly property FontLoader _barlowBold: FontLoader {
        source: "fonts/Barlow-Bold.ttf"
    }
    // Barlow Semi Condensed, for numbers, whichever text font is in use.
    readonly property FontLoader _barlowScRegular: FontLoader {
        source: "fonts/BarlowSemiCondensed-Regular.ttf"
    }
    readonly property FontLoader _barlowScMedium: FontLoader {
        source: "fonts/BarlowSemiCondensed-Medium.ttf"
    }
    readonly property FontLoader _barlowScSemiBold: FontLoader {
        source: "fonts/BarlowSemiCondensed-SemiBold.ttf"
    }

    readonly property string fontFamily: usingAudiSans ? _audiRoman.name : _barlowRegular.name
    // Audi Sans' bold is its own family; Barlow's bold is a weight of "Barlow".
    readonly property string fontFamilyBold: usingAudiSans ? _audiBold.name : _barlowRegular.name
    // Set `font.bold` to this next to fontFamilyBold. True for Barlow, where
    // it selects the real Barlow-Bold face (nothing is synthesised).
    readonly property bool fontBold: !usingAudiSans
    // Frequencies, times, distances (docs/DESIGN_LANGUAGE.md §4).
    readonly property string fontFamilyNumeric: _barlowScRegular.name

    readonly property int animMs: 160

    // Typography
    readonly property int fontSizeTitle: 24
    readonly property int fontSizeCorner: 20

    readonly property int fontSizeSubtitle: 24
    readonly property int fontSizeBody: 20

    // Quadrants

    readonly property int quadrantArcThickness: 5

    readonly property int quadrantLabelFontSize: 18

    readonly property color quadrantChipBackground: surface2
    readonly property color quadrantChipBorder: border2
    readonly property color quadrantChipLabel: text2

    readonly property int quadrantChipHeight: 40
    readonly property int quadrantChipVerticalInset: 6
    readonly property int quadrantChipHorizontalInset: 10
    readonly property int quadrantChipHorizontalPadding: 14
    readonly property int quadrantChipGlyphSize: 12

    readonly property var quadrantStates: ({
            "disabled": {
                "quadrantArcStroke": disabled,
                "quadrantChipColor": disabled,
            },
            "rest": {
                "quadrantArcStroke": arcRest,
                "quadrantChipColor": accent,
            },
            "active": {
                "quadrantArcStroke": accent,
                "quadrantChipColor": textOnAccent,
            }
        })

    readonly property var chipStates: ({
        "disabled": {
            "backgroundColor": bg,
            "borderColor": bg,
            "labelColor": disabled,
            "glyphColor": disabled,
        },
        "rest": {
            "backgroundColor": quadrantChipBackground,
            "borderColor": quadrantChipBorder,
            "labelColor": quadrantChipLabel,
            "glyphColor": accent,
        },
        "active": {
            "backgroundColor": accent,
            "borderColor": accent,
            "labelColor": textOnAccent,
            "glyphColor": textOnAccent,
        }
    })
}
