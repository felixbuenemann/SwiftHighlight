// Auto-generated from highlight.js
// Language: smalltalk

import Foundation

/// smalltalk language definition
public func smalltalkLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()

    lang.name = "Smalltalk"
    lang.aliases = ["st"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["self", "super", "nil", "true", "false", "thisContext"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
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
            return mode
        }()),
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("type")
            mode.begin = .regex("\\b[A-Z][A-Za-z0-9_]*")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-z][a-zA-Z0-9_]*:")
            mode.relevance = 0
            return mode
        }()),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\|[ ]*[a-z][a-zA-Z0-9_]*([ ]+[a-z][a-zA-Z0-9_]*)*[ ]*\\|")
            mode.returnBegin = true
            mode.end = .regex("\\|")
            mode.illegal = .regex("\\S")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("(\\|[ ]*)?[a-z][a-zA-Z0-9_]*")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("#\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode(mode1),
                .mode(mode4),
                .mode(mode2),
                .mode(mode3),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("string")
    mode1.begin = .regex("'")
    mode1.end = .regex("'")
    mode1.illegal = .regex("\\n")
    mode1.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode2.scope = .single("number")
    mode2.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode2.relevance = 0

    mode3.scope = .single("symbol")
    mode3.begin = .regex("#[a-zA-Z_]\\w*")

    mode4.scope = .single("string")
    mode4.begin = .regex("\\$.{1}")

    return lang
}

/// Register smalltalk language
public extension HighlightJS {
    func registerSmalltalk() {
        registerLanguage("smalltalk", definition: smalltalkLanguage)
    }
}
