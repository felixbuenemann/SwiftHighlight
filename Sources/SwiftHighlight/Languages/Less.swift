// Auto-generated from highlight.js
// Language: less

import Foundation

/// less language definition
public func lessLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()
    let mode9 = Mode()
    let mode10 = Mode()
    let mode11 = Mode()
    let mode12 = Mode()
    let mode13 = Mode()
    let mode14 = Mode()
    let mode15 = Mode()
    let mode16 = Mode()
    let mode17 = Mode()
    let mode18 = Mode()
    let mode19 = Mode()
    let mode20 = Mode()
    let mode21 = Mode()
    let mode22 = Mode()
    let mode23 = Mode()
    let mode24 = Mode()
    let mode25 = Mode()
    let mode26 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[a-z-]+" as Any, "keyword": "and or not only" as Any, "attribute": "width update scripting scan resolution prefers-reduced-transparency prefers-reduced-motion prefers-contrast prefers-color-scheme pointer overflow-inline overflow-block orientation monochrome min-width min-height max-width max-height inverted-colors hover height grid forced-colors display-mode device-width device-height device-aspect-ratio color-index color-gamut color aspect-ratio any-pointer any-hover" as Any])

    lang.name = "Less"
    lang.caseInsensitive = true
    lang.illegal = .regex("[=>'/<($\"]")
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode18),
        .mode(mode21),
        .mode(mode25),
        .mode(mode22),
        .mode(mode23),
        .mode(mode17),
    ]

    mode1.scope = .single("comment")
    mode1.begin = .regex("//")
    mode1.end = .regex("$")
    mode1.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("doctag")
            mode.begin = .regex("[ ]*(?=(TODO|FIXME|NOTE|BUG|OPTIMIZE|HACK|XXX):)")
            mode.end = .regex("(TODO|FIXME|NOTE|BUG|OPTIMIZE|HACK|XXX):")
            mode.excludeBegin = true
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[ ]+((?:I|a|is|so|us|to|at|if|in|it|on|[A-Za-z]+['](d|ve|re|ll|t|s|n)|[A-Za-z]+[-][a-z]+|[A-Za-z][a-z]{2,})[.]?[\\:]?([.][ ]|[ ])){3}")
            return mode
        }()),
    ]

    mode2.scope = .single("comment")
    mode2.begin = .regex("/\\*")
    mode2.end = .regex("\\*/")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("doctag")
            mode.begin = .regex("[ ]*(?=(TODO|FIXME|NOTE|BUG|OPTIMIZE|HACK|XXX):)")
            mode.end = .regex("(TODO|FIXME|NOTE|BUG|OPTIMIZE|HACK|XXX):")
            mode.excludeBegin = true
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[ ]+((?:I|a|is|so|us|to|at|if|in|it|on|[A-Za-z]+['](d|ve|re|ll|t|s|n)|[A-Za-z]+[-][a-z]+|[A-Za-z][a-z]{2,})[.]?[\\:]?([.][ ]|[ ])){3}")
            return mode
        }()),
    ]

    mode3.scope = .single("keyword")
    mode3.begin = .regex("@(import|media|charset|font-face|(-[a-z]+-)?keyframes|supports|document|namespace|page|viewport|host)\\b")
    mode3.starts = {
        let mode = Mode()
        mode.end = .regex("[;{}]")
        mode.keywords = keywords1
        mode.returnEnd = true
        mode.contains = [
            .mode(mode1),
            .mode(mode2),
            .mode(mode4),
            .mode(mode5),
            .mode(mode6),
            .mode(mode7),
            .mode(mode8),
            .mode(mode9),
            .mode(mode10),
            .mode(mode11),
            .mode(mode12),
            .mode(mode13),
            .mode(mode14),
            .mode(mode15),
            .mode(mode16),
            .mode(mode17),
        ]
        mode.relevance = 0
        return mode
    }()

    mode4.scope = .single("string")
    mode4.begin = .regex("~?'.*?'")

    mode5.scope = .single("string")
    mode5.begin = .regex("~?\".*?\"")

    mode6.scope = .single("number")
    mode6.begin = .regex("\\b\\d+(\\.\\d+)?(%|em|ex|ch|rem|vw|vh|vmin|vmax|cm|mm|in|pt|pc|px|deg|grad|rad|turn|s|ms|Hz|kHz|dpi|dpcm|dppx)?")
    mode6.relevance = 0

    mode7.begin = .regex("(url|data-uri)\\(")
    mode7.starts = {
        let mode = Mode()
        mode.scope = .single("string")
        mode.end = .regex("[\\)\\n]")
        mode.excludeEnd = true
        return mode
    }()

    mode8.scope = .single("number")
    mode8.begin = .regex("\\b[Uu]\\+[0-9A-Fa-f][0-9A-Fa-f?]{0,5}(-[0-9A-Fa-f][0-9A-Fa-f]{0,5})?")

    mode9.scope = .single("number")
    mode9.begin = .regex("#(([0-9a-fA-F]{3,4})|(([0-9a-fA-F]{2}){3,4}))\\b")

    mode10.begin = .regex("\\(")
    mode10.end = .regex("\\)")
    mode10.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .selfReference,
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
    ]
    mode10.keywords = keywords1
    mode10.relevance = 0

    mode11.scope = .single("variable")
    mode11.begin = .regex("@@?[\\w-]+")
    mode11.relevance = 10

    mode12.scope = .single("variable")
    mode12.begin = .regex("@\\{[\\w-]+\\}")

    mode13.scope = .single("built_in")
    mode13.begin = .regex("~?`[^`]*?`")

    mode14.scope = .single("attribute")
    mode14.begin = .regex("[\\w-]+\\s*:")
    mode14.end = .regex(":")
    mode14.returnBegin = true
    mode14.excludeEnd = true

    mode15.scope = .single("meta")
    mode15.begin = .regex("!important")

    mode16.beginKeywords = "and not"

    mode17.scope = .single("built_in")
    mode17.begin = .regex("[\\w-]+(?=\\()")

    mode18.scope = .single("variable")
    mode18.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("@[\\w-]+\\s*:")
            mode.relevance = 15
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("@[\\w-]+")
            return mode
        }(),
    ]
    mode18.starts = {
        let mode = Mode()
        mode.end = .regex("[;}]")
        mode.returnEnd = true
        mode.contains = [
            .mode(mode1),
            .mode(mode2),
            .mode(mode4),
            .mode(mode5),
            .mode(mode6),
            .mode(mode7),
            .mode(mode8),
            .mode(mode9),
            .mode(mode10),
            .mode(mode11),
            .mode(mode12),
            .mode(mode13),
            .mode(mode14),
            .mode(mode15),
            .mode(mode16),
            .mode(mode17),
            .mode(mode19),
            .mode(mode20),
        ]
        return mode
    }()

    mode19.match = .regex("[a-zA-Z_][a-zA-Z0-9_-]*|--[0-9][a-zA-Z0-9_-]*")
    mode19.relevance = 0

    mode20.begin = .regex("\\{")
    mode20.end = .regex("\\}")
    mode20.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode18),
        .mode(mode21),
        .mode(mode25),
        .mode(mode22),
        .mode(mode23),
        .mode(mode17),
    ]

    mode21.begin = .regex("[\\w-]+:(:)?(where|visited|valid|user-invalid|target-within|target|spelling-error|slotted|selection|scope|root|right|required|read-write|read-only|placeholder-shown|placeholder|past|part|out-of-range|optional|only-of-type|only-child|nth-of-type|nth-last-of-type|nth-last-col|nth-last-child|nth-col|nth-child|not|marker|local-link|link|left|last-of-type|last-child|lang|is|invalid|indeterminate|in-range|hover|host-context|host|has|grammar-error|future|fullscreen|focus-within|focus-visible|focus|first-of-type|first-line|first-letter|first-child|first|enabled|empty|drop|disabled|dir|defined|default|current|cue-region|cue|checked|blank|before|backdrop|any-link|after|active)")
    mode21.returnBegin = true
    mode21.contains = [
        .mode(mode22),
    ]

    mode22.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("[\\.#:&\\[>]")
            mode.end = .regex("[;{}]")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([\\w-]+|@\\{[\\w-]+\\})")
            mode.end = .regex("\\{")
            return mode
        }(),
    ]
    mode22.returnBegin = true
    mode22.returnEnd = true
    mode22.illegal = .regex("[<='$\"]")
    mode22.relevance = 0
    mode22.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode23),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.begin = .regex("all\\b")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.begin = .regex("@\\{[\\w-]+\\}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\b(a|abbr|address|article|aside|audio|b|blockquote|body|button|canvas|caption|cite|code|dd|del|details|dfn|div|dl|dt|em|fieldset|figcaption|figure|footer|form|h1|h2|h3|h4|h5|h6|header|hgroup|html|i|iframe|img|input|ins|kbd|label|legend|li|main|mark|menu|nav|object|ol|optgroup|option|p|picture|q|quote|samp|section|select|source|span|strong|summary|sup|table|tbody|td|textarea|tfoot|th|thead|time|tr|ul|var|video|defs|g|marker|mask|pattern|svg|switch|symbol|feBlend|feColorMatrix|feComponentTransfer|feComposite|feConvolveMatrix|feDiffuseLighting|feDisplacementMap|feFlood|feGaussianBlur|feImage|feMerge|feMorphology|feOffset|feSpecularLighting|feTile|feTurbulence|linearGradient|radialGradient|stop|circle|ellipse|image|line|path|polygon|polyline|rect|text|use|textPath|tspan|foreignObject|clipPath)\\b")
            mode.scope = .single("selector-tag")
            return mode
        }()),
        .mode(mode6),
        .mode({
            let mode = Mode()
            mode.scope = .single("selector-tag")
            mode.begin = .regex("([\\w-]+|@\\{[\\w-]+\\})")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("selector-id")
            mode.begin = .regex("#((?:[\\w-]|\\\\(?:[\\da-fA-F]{6}(?=[\\da-fA-F])|[\\da-fA-F]{1,6}(?![\\da-fA-F]) ?|[^\\da-fA-F\\r\\n]))(?:[\\w-]|\\\\(?:[\\da-fA-F]{6}(?=[\\da-fA-F])|[\\da-fA-F]{1,6}(?![\\da-fA-F]) ?|[^\\da-fA-F\\r\\n]))*|@\\{[\\w-]+\\})")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("selector-class")
            mode.begin = .regex("\\.((?:[\\w-]|\\\\(?:[\\da-fA-F]{6}(?=[\\da-fA-F])|[\\da-fA-F]{1,6}(?![\\da-fA-F]) ?|[^\\da-fA-F\\r\\n]))(?:[\\w-]|\\\\(?:[\\da-fA-F]{6}(?=[\\da-fA-F])|[\\da-fA-F]{1,6}(?![\\da-fA-F]) ?|[^\\da-fA-F\\r\\n]))*|@\\{[\\w-]+\\})")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("selector-tag")
            mode.begin = .regex("&")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("selector-attr")
            mode.begin = .regex("\\[")
            mode.end = .regex("\\]")
            mode.illegal = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("'")
                    mode.end = .regex("'")
                    mode.illegal = .regex("\\n")
                    mode.contains = [
                        .mode(mode24),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"")
                    mode.illegal = .regex("\\n")
                    mode.contains = [
                        .mode(mode24),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("selector-pseudo")
            mode.begin = .regex(":(where|visited|valid|user-invalid|target-within|target|scope|root|right|required|read-write|read-only|placeholder-shown|past|out-of-range|optional|only-of-type|only-child|nth-of-type|nth-last-of-type|nth-last-col|nth-last-child|nth-col|nth-child|not|local-link|link|left|last-of-type|last-child|lang|is|invalid|indeterminate|in-range|hover|host-context|host|has|future|fullscreen|focus-within|focus-visible|focus|first-of-type|first-child|first|enabled|empty|drop|disabled|dir|defined|default|current|checked|blank|any-link|active)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("selector-pseudo")
            mode.begin = .regex(":(:)?(spelling-error|slotted|selection|placeholder|part|marker|grammar-error|first-line|first-letter|cue-region|cue|before|backdrop|after)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
                .mode(mode8),
                .mode(mode9),
                .mode(mode10),
                .mode(mode11),
                .mode(mode12),
                .mode(mode13),
                .mode(mode14),
                .mode(mode15),
                .mode(mode16),
                .mode(mode17),
                .mode(mode19),
                .mode(mode20),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("!important")
            return mode
        }()),
        .mode(mode17),
    ]

    mode23.beginKeywords = "when"
    mode23.endsWithParent = true
    mode23.contains = [
        .mode({
            let mode = Mode()
            mode.beginKeywords = "and not"
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
    ]

    mode24.begin = .regex("\\\\[\\s\\S]")
    mode24.relevance = 0

    mode25.begin = .regex("([\\w-]+|@\\{[\\w-]+\\})\\s*:")
    mode25.returnBegin = true
    mode25.end = .regex("[;}]")
    mode25.relevance = 0
    mode25.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("-(webkit|moz|ms|o)-")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attr")
            mode.begin = .regex("--[A-Za-z_][A-Za-z0-9_-]*")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attribute")
            mode.begin = .regex("\\b(zoom|z-index|y|x|writing-mode|word-wrap|word-spacing|word-break|will-change|width|widows|white-space-collapse|white-space|voice-volume|voice-stress|voice-rate|voice-range|voice-pitch|voice-family|voice-duration|voice-balance|visibility|view-transition-name|view-timeline-name|view-timeline-inset|view-timeline-axis|view-timeline|vertical-align|vector-effect|user-select|user-modify|unicode-range|unicode-bidi|translate|transition-timing-function|transition-property|transition-duration|transition-delay|transition-behavior|transition|transform-style|transform-origin|transform-box|transform|touch-action|top|timeline-scope|text-wrap-style|text-wrap-mode|text-wrap|text-underline-position|text-underline-offset|text-transform|text-size-adjust|text-shadow|text-rendering|text-overflow|text-orientation|text-justify|text-indent|text-emphasis-style|text-emphasis-position|text-emphasis-color|text-emphasis|text-decoration-thickness|text-decoration-style|text-decoration-skip-ink|text-decoration-skip|text-decoration-line|text-decoration-color|text-decoration|text-combine-upright|text-anchor|text-align-last|text-align-all|text-align|table-layout|tab-size|stroke-width|stroke-opacity|stroke-miterlimit|stroke-linejoin|stroke-linecap|stroke-dashoffset|stroke-dasharray|stroke|stop-opacity|stop-color|src|speak-as|speak|shape-rendering|shape-outside|shape-margin|shape-image-threshold|scrollbar-width|scrollbar-gutter|scrollbar-color|scroll-timeline-name|scroll-timeline-axis|scroll-timeline|scroll-snap-type|scroll-snap-stop|scroll-snap-align|scroll-padding-top|scroll-padding-right|scroll-padding-left|scroll-padding-inline-start|scroll-padding-inline-end|scroll-padding-inline|scroll-padding-bottom|scroll-padding-block-start|scroll-padding-block-end|scroll-padding-block|scroll-padding|scroll-margin-top|scroll-margin-right|scroll-margin-left|scroll-margin-inline-start|scroll-margin-inline-end|scroll-margin-inline|scroll-margin-bottom|scroll-margin-block-start|scroll-margin-block-end|scroll-margin-block|scroll-margin|scroll-behavior|scale|ruby-position|ruby-align|row-gap|rotate|right|rest-before|rest-after|rest|resize|r|quotes|print-color-adjust|position-visibility|position-anchor|position|pointer-events|place-self|place-items|place-content|perspective-origin|perspective|pause-before|pause-after|pause|paint-order|page-break-inside|page-break-before|page-break-after|page|padding-top|padding-right|padding-left|padding-inline-start|padding-inline-end|padding-inline|padding-bottom|padding-block-start|padding-block-end|padding-block|padding|overscroll-behavior-y|overscroll-behavior-x|overscroll-behavior-inline|overscroll-behavior-block|overscroll-behavior|overlay|overflow-y|overflow-x|overflow-wrap|overflow-inline|overflow-clip-margin|overflow-block|overflow-anchor|overflow|outline-width|outline-style|outline-offset|outline-color|outline|orphans|order|opacity|offset-rotate|offset-position|offset-path|offset-distance|offset-anchor|offset|object-position|object-fit|normal|none|nav-up|nav-right|nav-left|nav-index|nav-down|mix-blend-mode|min-width|min-inline-size|min-height|min-block-size|max-width|max-inline-size|max-height|max-block-size|math-style|math-shift|math-depth|masonry-auto-flow|mask-type|mask-size|mask-repeat|mask-position|mask-origin|mask-mode|mask-image|mask-composite|mask-clip|mask-border-width|mask-border-source|mask-border-slice|mask-border-repeat|mask-border-outset|mask-border-mode|mask-border|mask|marks|marker-start|marker-mid|marker-end|marker|margin-trim|margin-top|margin-right|margin-left|margin-inline-start|margin-inline-end|margin-inline|margin-bottom|margin-block-start|margin-block-end|margin-block|margin|list-style-type|list-style-position|list-style-image|list-style|line-height-step|line-height|line-break|lighting-color|letter-spacing|left|kerning|justify-self|justify-items|justify-content|isolation|inset-inline-start|inset-inline-end|inset-inline|inset-block-start|inset-block-end|inset-block|inset-area|inset|inline-size|initial-letter-align|initial-letter|ime-mode|image-resolution|image-rendering|image-orientation|icon|hyphens|hyphenate-limit-chars|hyphenate-character|height|hanging-punctuation|grid-template-rows|grid-template-columns|grid-template-areas|grid-template|grid-row-start|grid-row-end|grid-row|grid-gap|grid-column-start|grid-column-end|grid-column|grid-auto-rows|grid-auto-flow|grid-auto-columns|grid-area|grid|glyph-orientation-vertical|glyph-orientation-horizontal|gap|forced-color-adjust|font-weight|font-variation-settings|font-variant-position|font-variant-numeric|font-variant-ligatures|font-variant-emoji|font-variant-east-asian|font-variant-caps|font-variant-alternates|font-variant|font-synthesis-weight|font-synthesis-style|font-synthesis-small-caps|font-synthesis-position|font-synthesis|font-style|font-stretch|font-smoothing|font-smooth|font-size-adjust|font-size|font-palette|font-optical-sizing|font-language-override|font-kerning|font-feature-settings|font-family|font-display|font|flow|flood-opacity|flood-color|float|flex-wrap|flex-shrink|flex-grow|flex-flow|flex-direction|flex-basis|flex|filter|fill-rule|fill-opacity|fill|field-sizing|enable-background|empty-cells|dominant-baseline|display|direction|cy|cx|cursor|cue-before|cue-after|cue|counter-set|counter-reset|counter-increment|corner-top-right-shape|corner-top-left-shape|corner-shape|corner-bottom-right-shape|corner-bottom-left-shape|content-visibility|content|container-type|container-name|container|contain-intrinsic-width|contain-intrinsic-size|contain-intrinsic-inline-size|contain-intrinsic-height|contain-intrinsic-block-size|contain|columns|column-width|column-span|column-rule-width|column-rule-style|column-rule-color|column-rule|column-gap|column-fill|column-count|color-scheme|color-rendering|color-profile|color-interpolation-filters|color-interpolation|color|clip-rule|clip-path|clip|clear|caret-color|caption-side|break-inside|break-before|break-after|box-sizing|box-shadow|box-pack|box-orient|box-ordinal-group|box-lines|box-flex-group|box-flex|box-direction|box-decoration-break|box-align|bottom|border-width|border-top-width|border-top-style|border-top-right-radius|border-top-left-radius|border-top-color|border-top|border-style|border-start-start-radius|border-start-end-radius|border-spacing|border-right-width|border-right-style|border-right-color|border-right|border-radius|border-left-width|border-left-style|border-left-color|border-left|border-inline-width|border-inline-style|border-inline-start-width|border-inline-start-style|border-inline-start-color|border-inline-start|border-inline-end-width|border-inline-end-style|border-inline-end-color|border-inline-end|border-inline-color|border-inline|border-image-width|border-image-source|border-image-slice|border-image-repeat|border-image-outset|border-image|border-end-start-radius|border-end-end-radius|border-color|border-collapse|border-bottom-width|border-bottom-style|border-bottom-right-radius|border-bottom-left-radius|border-bottom-color|border-bottom|border-block-width|border-block-style|border-block-start-width|border-block-start-style|border-block-start-color|border-block-start|border-block-end-width|border-block-end-style|border-block-end-color|border-block-end|border-block-color|border-block|border|block-size|baseline-shift|background-size|background-repeat|background-position-y|background-position-x|background-position|background-origin|background-image|background-color|background-clip|background-blend-mode|background-attachment|background|backface-visibility|backdrop-filter|aspect-ratio|appearance|animation-timing-function|animation-timeline|animation-range-start|animation-range-end|animation-range|animation-play-state|animation-name|animation-iteration-count|animation-fill-mode|animation-duration|animation-direction|animation-delay|animation-composition|animation|anchor-name|all|alignment-baseline|align-self|align-items|align-content|accent-color)\\b")
            mode.end = .regex("(?=:)")
            mode.starts = {
                let mode = Mode()
                mode.endsWithParent = true
                mode.illegal = .regex("[<=$]")
                mode.relevance = 0
                mode.contains = [
                    .mode(mode1),
                    .mode(mode2),
                    .mode(mode4),
                    .mode(mode5),
                    .mode(mode6),
                    .mode(mode7),
                    .mode(mode8),
                    .mode(mode9),
                    .mode(mode26),
                    .mode(mode11),
                    .mode(mode12),
                    .mode(mode13),
                    .mode(mode14),
                    .mode(mode15),
                    .mode(mode16),
                    .mode(mode17),
                    .mode(mode19),
                ]
                return mode
            }()
            return mode
        }()),
    ]

    mode26.begin = .regex("\\(")
    mode26.end = .regex("\\)")
    mode26.keywords = keywords1
    mode26.relevance = 0
    mode26.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .selfReference,
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
        .mode(mode19),
    ]

    return lang
}

/// Register less language
public extension HighlightJS {
    func registerLess() {
        registerLanguage("less", definition: lessLanguage)
    }
}
