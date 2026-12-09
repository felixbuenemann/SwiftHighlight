// Auto-generated from highlight.js
// Language: elm

import Foundation

/// elm language definition
public func elmLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()

    lang.name = "Elm"
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["let", "in", "if", "then", "else", "case", "of", "where", "module", "import", "exposing", "type", "alias", "as", "infix", "infixl", "infixr", "port", "effect", "command", "subscription"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.beginKeywords = "port effect module"
            mode.end = .regex("exposing")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "port effect module where command subscription exposing" as Any])
            mode.contains = [
                .mode(mode1),
                .mode(mode3),
            ]
            mode.illegal = .regex("\\W\\.|;")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("import")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "import as exposing" as Any])
            mode.contains = [
                .mode(mode1),
                .mode(mode3),
            ]
            mode.illegal = .regex("\\W\\.|;")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("type")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "type alias" as Any])
            mode.contains = [
                .mode(mode4),
                .mode(mode1),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\{")
                    mode.end = .regex("\\}")
                    mode.contains = [
                        .mode(mode2),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "infix infixl infixr"
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("port")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "port" as Any])
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'\\\\?.")
            mode.end = .regex("'")
            mode.illegal = .regex(".")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\\\[\\s\\S]")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode(mode5),
        .mode(mode4),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("^[_a-z][\\w']*")
            mode.relevance = 0
            return mode
        }()),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.begin = .regex("->|<-")
            return mode
        }()),
    ]
    lang.illegal = .regex(";")

    mode1.begin = .regex("\\(")
    mode1.end = .regex("\\)")
    mode1.illegal = .regex("\"")
    mode1.contains = [
        .mode(mode2),
        .mode(mode3),
    ]

    mode2.scope = .single("type")
    mode2.begin = .regex("\\b[A-Z][\\w]*(\\((\\.\\.|,|\\w+)\\))?")

    mode3.variants = [
        {
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("--")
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
        }(),
        {
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\{-")
            mode.end = .regex("-\\}")
            mode.contains = [
                .selfReference,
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
        }(),
    ]

    mode4.scope = .single("type")
    mode4.begin = .regex("\\b[A-Z][\\w']*")
    mode4.relevance = 0

    mode5.scope = .single("number")
    mode5.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode5.relevance = 0

    return lang
}

/// Register elm language
public extension HighlightJS {
    func registerElm() {
        registerLanguage("elm", definition: elmLanguage)
    }
}
