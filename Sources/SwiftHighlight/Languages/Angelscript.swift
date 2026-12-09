// Auto-generated from highlight.js
// Language: angelscript

import Foundation

/// angelscript language definition
public func angelscriptLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()

    lang.name = "AngelScript"
    lang.aliases = ["asc"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["for", "in|0", "break", "continue", "while", "do|0", "return", "if", "else", "case", "switch", "namespace", "is", "cast", "or", "and", "xor", "not", "get|0", "inout|10", "out", "override", "set|0", "private", "public", "const", "default|0", "final", "shared", "external", "mixin|10", "enum", "typedef", "funcdef", "this", "super", "import", "from", "interface", "abstract|0", "try", "catch", "protected", "explicit", "property"] as Any])
    lang.illegal = .regex("(^using\\s+[A-Za-z0-9_\\.]+;$|\\bfunction\\s*[^\\(])")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode1),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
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
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("//")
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
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*")
            mode.end = .regex("\\*/")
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
            mode.begin = .regex("^\\s*\\[")
            mode.end = .regex("\\]")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "interface namespace"
            mode.end = .regex("\\{")
            mode.illegal = .regex("[;.\\-]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("symbol")
                    mode.begin = .regex("[a-zA-Z0-9_]+")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "class"
            mode.end = .regex("\\{")
            mode.illegal = .regex("[;.\\-]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("symbol")
                    mode.begin = .regex("[a-zA-Z0-9_]+")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("[\\:,]\\s*")
                            mode.contains = [
                                .mode({
                                    let mode = Mode()
                                    mode.scope = .single("symbol")
                                    mode.begin = .regex("[a-zA-Z0-9_]+")
                                    return mode
                                }()),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode(mode2),
        .mode(mode4),
        .mode({
            let mode = Mode()
            mode.scope = .single("literal")
            mode.begin = .regex("\\b(null|true|false)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.relevance = 0
            mode.begin = .regex("(-?)(\\b0[xXbBoOdD][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?f?|\\.\\d+f?)([eE][-+]?\\d+f?)?)")
            return mode
        }()),
    ]

    mode1.begin = .regex("\\\\[\\s\\S]")
    mode1.relevance = 0

    mode2.scope = .single("built_in")
    mode2.begin = .regex("\\b(void|bool|int8|int16|int32|int64|int|uint8|uint16|uint32|uint64|uint|string|ref|array|double|float|auto|dictionary)")
    mode2.contains = [
        .mode(mode3),
    ]

    mode3.scope = .single("keyword")
    mode3.begin = .regex("<")
    mode3.end = .regex(">")
    mode3.contains = [
        .mode(mode2),
        .mode(mode4),
    ]

    mode4.scope = .single("symbol")
    mode4.begin = .regex("[a-zA-Z0-9_]+@")
    mode4.contains = [
        .mode(mode3),
    ]

    return lang
}

/// Register angelscript language
public extension HighlightJS {
    func registerAngelscript() {
        registerLanguage("angelscript", definition: angelscriptLanguage)
    }
}
