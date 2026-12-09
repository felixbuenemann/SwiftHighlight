// Auto-generated from highlight.js
// Language: dts

import Foundation

/// dts language definition
public func dtsLanguage(_ hljs: HighlightJS) -> Language {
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

    lang.name = "Device Tree"
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("title.class")
            mode.begin = .regex("^\\/(?=\\s*\\{)")
            mode.relevance = 10
            return mode
        }()),
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.begin = .regex("/[a-z][a-z\\d-]*/")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("^\\s*[a-zA-Z_][a-zA-Z\\d_]*:")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title.class")
            mode.begin = .regex("[a-zA-Z_][a-zA-Z\\d_@-]*(?=\\s\\{)")
            mode.relevance = 0.2
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.relevance = 0
            mode.match = .array([.regex("[a-z][a-z-,]+"), .regex("\\s*"), .regex("=")])
            mode.scope = .multi([1: "attr", 3: "operator"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("[a-z][a-z-,]+(?=;)")
            mode.relevance = 0
            mode.scope = .single("attr")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("params")
            mode.relevance = 0
            mode.begin = .regex("<")
            mode.end = .regex(">")
            mode.contains = [
                .mode(mode2),
                .mode(mode1),
            ]
            return mode
        }()),
        .mode(mode3),
        .mode(mode4),
        .mode(mode2),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("#")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "if else elif endif define undef ifdef ifndef" as Any])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\\\\\n")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "include"
                    mode.end = .regex("$")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "include" as Any])
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.variants = [
                                mode6,
                                mode8,
                                mode9,
                            ]
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.begin = .regex("<")
                            mode.end = .regex(">")
                            mode.illegal = .regex("\\n")
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
                .mode(mode4),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("punctuation")
            mode.relevance = 0
            mode.match = .regex("\\};|[;{}]")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z]\\w*::")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "" as Any])
            return mode
        }()),
    ]

    mode1.scope = .single("variable")
    mode1.begin = .regex("&[a-z\\d_]*\\b")

    mode2.scope = .single("number")
    mode2.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\b(\\d+(\\.\\d*)?|\\.\\d+)(u|U|l|L|ul|UL|f|F)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            return mode
        }(),
    ]
    mode2.relevance = 0

    mode3.scope = .single("comment")
    mode3.begin = .regex("//")
    mode3.end = .regex("$")
    mode3.contains = [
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

    mode4.scope = .single("comment")
    mode4.begin = .regex("/\\*")
    mode4.end = .regex("\\*/")
    mode4.contains = [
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

    mode5.scope = .single("string")
    mode5.variants = [
        mode6,
        mode8,
        mode9,
    ]

    mode6.scope = .single("string")
    mode6.begin = .regex("((u8?|U)|L)?\"")
    mode6.end = .regex("\"")
    mode6.illegal = .regex("\\n")
    mode6.contains = [
        .mode(mode7),
    ]

    mode7.begin = .regex("\\\\[\\s\\S]")
    mode7.relevance = 0

    mode8.begin = .regex("(u8?|U)?R\"")
    mode8.end = .regex("\"")
    mode8.contains = [
        .mode(mode7),
    ]

    mode9.begin = .regex("'\\\\?.")
    mode9.end = .regex("'")
    mode9.illegal = .regex(".")

    return lang
}

/// Register dts language
public extension HighlightJS {
    func registerDts() {
        registerLanguage("dts", definition: dtsLanguage)
    }
}
