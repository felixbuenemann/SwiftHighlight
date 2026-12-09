// Auto-generated from highlight.js
// Language: prolog

import Foundation

/// prolog language definition
public func prologLanguage(_ hljs: HighlightJS) -> Language {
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

    lang.name = "Prolog"
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\.$")
            return mode
        }()),
    ]

    mode1.begin = .regex("[a-z][A-Za-z0-9_]*")
    mode1.relevance = 0

    mode2.scope = .single("symbol")
    mode2.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("[A-Z][a-zA-Z0-9_]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("_[A-Za-z0-9_]*")
            return mode
        }(),
    ]
    mode2.relevance = 0

    mode3.begin = .regex("\\(")
    mode3.end = .regex("\\)")
    mode3.relevance = 0
    mode3.contains = [
        .mode(mode1),
        .mode(mode2),
        .selfReference,
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
    ]

    mode4.begin = .regex(":-")

    mode5.begin = .regex("\\[")
    mode5.end = .regex("\\]")
    mode5.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .selfReference,
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
    ]

    mode6.scope = .single("comment")
    mode6.begin = .regex("%")
    mode6.end = .regex("$")
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\b(a|an|the|are|I'm|isn't|don't|doesn't|won't|but|just|should|pretty|simply|enough|gonna|going|wtf|so|such|will|you|your|they|like|more)\\b")
            return mode
        }()),
    ]

    mode7.scope = .single("comment")
    mode7.begin = .regex("/\\*")
    mode7.end = .regex("\\*/")
    mode7.contains = [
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

    mode8.scope = .single("string")
    mode8.begin = .regex("\"")
    mode8.end = .regex("\"")
    mode8.illegal = .regex("\\n")
    mode8.contains = [
        .mode(mode9),
    ]

    mode9.begin = .regex("\\\\[\\s\\S]")
    mode9.relevance = 0

    mode10.scope = .single("string")
    mode10.begin = .regex("'")
    mode10.end = .regex("'")
    mode10.illegal = .regex("\\n")
    mode10.contains = [
        .mode(mode9),
    ]

    mode11.scope = .single("string")
    mode11.begin = .regex("`")
    mode11.end = .regex("`")
    mode11.contains = [
        .mode(mode9),
    ]

    mode12.scope = .single("string")
    mode12.begin = .regex("0'(\\\\'|.)")

    mode13.scope = .single("string")
    mode13.begin = .regex("0'\\\\s")

    mode14.scope = .single("number")
    mode14.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode14.relevance = 0

    return lang
}

/// Register prolog language
public extension HighlightJS {
    func registerProlog() {
        registerLanguage("prolog", definition: prologLanguage)
    }
}
