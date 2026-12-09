// Auto-generated from highlight.js
// Language: gcode

import Foundation

/// gcode language definition
public func gcodeLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()

    lang.name = "G-code (ISO 6983)"
    lang.aliases = ["nc"]
    lang.caseInsensitive = true
    lang.disableAutodetect = true
    lang.keywords = .grouped(["$pattern": "[A-Z]+|%" as Any, "keyword": ["THEN", "ELSE", "ENDIF", "IF", "GOTO", "DO", "WHILE", "WH", "END", "CALL", "SUB", "ENDSUB", "EQ", "NE", "LT", "GT", "LE", "GE", "AND", "OR", "XOR", "%"] as Any, "built_in": ["ATAN", "ABS", "ACOS", "ASIN", "COS", "EXP", "FIX", "FUP", "ROUND", "LN", "SIN", "SQRT", "TAN", "EXISTS"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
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
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex(";")
            mode.end = .regex("$")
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
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode1),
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
                .mode(mode1),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title.function")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\b[GM]\\s*\\d+(\\.\\d+)?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("[GM]\\s*\\d+(\\.\\d+)?")
                    mode.onBegin = GrammarCallbacks.gcodeLetter
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\bT\\s*\\d+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("T\\s*\\d+")
                    mode.onBegin = GrammarCallbacks.gcodeLetter
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\bO\\s*\\d+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("O\\s*\\d+")
                    mode.onBegin = GrammarCallbacks.gcodeLetter
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\bO<.+>")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("O<.+>")
                    mode.onBegin = GrammarCallbacks.gcodeLetter
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\*\\s*\\d+\\s*$")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("operator")
            mode.match = .regex("^N\\s*\\d+")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.match = .regex("-?#\\s*\\d+")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("property")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\b[ABCUVWXYZ]\\s*[+-]?((\\.\\d+)|(\\d+)(\\.\\d*)?)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("[ABCUVWXYZ]\\s*[+-]?((\\.\\d+)|(\\d+)(\\.\\d*)?)")
                    mode.onBegin = GrammarCallbacks.gcodeLetter
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("params")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\b[FHIJKPQRS]\\s*[+-]?((\\.\\d+)|(\\d+)(\\.\\d*)?)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("[FHIJKPQRS]\\s*[+-]?((\\.\\d+)|(\\d+)(\\.\\d*)?)")
                    mode.onBegin = GrammarCallbacks.gcodeLetter
                    return mode
                }(),
            ]
            return mode
        }()),
    ]

    mode1.begin = .regex("\\\\[\\s\\S]")
    mode1.relevance = 0

    return lang
}

/// Register gcode language
public extension HighlightJS {
    func registerGcode() {
        registerLanguage("gcode", definition: gcodeLanguage)
    }
}
