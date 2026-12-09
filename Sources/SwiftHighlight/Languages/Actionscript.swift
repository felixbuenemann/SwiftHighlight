// Auto-generated from highlight.js
// Language: actionscript

import Foundation

/// actionscript language definition
public func actionscriptLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()

    lang.name = "ActionScript"
    lang.aliases = ["as"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["as", "break", "case", "catch", "class", "const", "continue", "default", "delete", "do", "dynamic", "each", "else", "extends", "final", "finally", "for", "function", "get", "if", "implements", "import", "in", "include", "instanceof", "interface", "internal", "is", "namespace", "native", "new", "override", "package", "private", "protected", "public", "return", "set", "static", "super", "switch", "this", "throw", "try", "typeof", "use", "var", "void", "while", "with"] as Any, "literal": ["true", "false", "null", "undefined"] as Any])
    lang.contains = [
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\bpackage"), .regex("\\s+"), .regex("[a-zA-Z_$][a-zA-Z0-9_$]*(\\.[a-zA-Z_$][a-zA-Z0-9_$]*)*")])
            mode.scope = .multi([1: "keyword", 3: "title.class"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\b(?:class|interface|extends|implements)"), .regex("\\s+"), .regex("[a-zA-Z_$][a-zA-Z0-9_$]*")])
            mode.scope = .multi([1: "keyword", 3: "title.class"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.beginKeywords = "import include"
            mode.end = .regex(";")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "import include" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "function"
            mode.end = .regex("[{;]")
            mode.excludeEnd = true
            mode.illegal = .regex("\\S")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[a-zA-Z]\\w*")
                    mode.relevance = 0
                    mode.scope = .single("title.function")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode3),
                        .mode(mode4),
                        .mode(mode5),
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("rest_arg")
                            mode.begin = .regex("[.]{3}")
                            mode.end = .regex("[a-zA-Z_$][a-zA-Z0-9_$]*")
                            mode.relevance = 10
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex(":\\s*([*]|[a-zA-Z_$][a-zA-Z0-9_$]*)")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\.\\s*[a-zA-Z_]\\w*")
            mode.relevance = 0
            return mode
        }()),
    ]
    lang.illegal = .regex("#")

    mode1.scope = .single("string")
    mode1.begin = .regex("'")
    mode1.end = .regex("'")
    mode1.illegal = .regex("\\n")
    mode1.contains = [
        .mode(mode2),
    ]

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    mode3.scope = .single("string")
    mode3.begin = .regex("\"")
    mode3.end = .regex("\"")
    mode3.illegal = .regex("\\n")
    mode3.contains = [
        .mode(mode2),
    ]

    mode4.scope = .single("comment")
    mode4.begin = .regex("//")
    mode4.end = .regex("$")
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

    mode5.scope = .single("comment")
    mode5.begin = .regex("/\\*")
    mode5.end = .regex("\\*/")
    mode5.contains = [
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

    return lang
}

/// Register actionscript language
public extension HighlightJS {
    func registerActionscript() {
        registerLanguage("actionscript", definition: actionscriptLanguage)
    }
}
