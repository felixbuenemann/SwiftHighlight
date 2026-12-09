// Auto-generated from highlight.js
// Language: csharp

import Foundation

/// csharp language definition
public func csharpLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["abstract", "as", "base", "break", "case", "catch", "class", "const", "continue", "do", "else", "event", "explicit", "extern", "finally", "fixed", "for", "foreach", "goto", "if", "implicit", "in", "interface", "internal", "is", "lock", "namespace", "new", "operator", "out", "override", "params", "private", "protected", "public", "readonly", "record", "ref", "return", "scoped", "sealed", "sizeof", "stackalloc", "static", "struct", "switch", "this", "throw", "try", "typeof", "unchecked", "unsafe", "using", "virtual", "void", "volatile", "while", "add", "alias", "and", "ascending", "args", "async", "await", "by", "descending", "equals", "file", "from", "get", "global", "group", "init", "into", "join", "let", "nameof", "not", "notnull", "on", "or", "orderby", "partial", "remove", "required", "select", "set", "unmanaged", "value|0", "var", "when", "where", "with", "yield"] as Any, "built_in": ["bool", "byte", "char", "decimal", "delegate", "double", "dynamic", "enum", "float", "int", "long", "nint", "nuint", "object", "sbyte", "short", "string", "ulong", "uint", "ushort"] as Any, "literal": ["default", "false", "null", "true"] as Any])

    lang.name = "C#"
    lang.aliases = ["cs", "c#"]
    lang.keywords = keywords1
    lang.illegal = .regex("::")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("///")
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("doctag")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.begin = .regex("///")
                            mode.relevance = 0
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.begin = .regex("<!--|-->")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.begin = .regex("</?")
                            mode.end = .regex(">")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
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
            mode.returnBegin = true
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("#")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "if else elif endif define undef warning error line region endregion pragma checksum" as Any])
            return mode
        }()),
        .mode(mode5),
        .mode(mode13),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "class interface"
            mode.relevance = 0
            mode.end = .regex("[{;=]")
            mode.illegal = .regex("[^\\s:,]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "where class"
                    return mode
                }()),
                .mode(mode15),
                .mode(mode16),
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "namespace"
            mode.relevance = 0
            mode.end = .regex("[{;=]")
            mode.illegal = .regex("[^\\s:]")
            mode.contains = [
                .mode(mode15),
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "record"
            mode.relevance = 0
            mode.end = .regex("[{;=]")
            mode.illegal = .regex("[^\\s:]")
            mode.contains = [
                .mode(mode15),
                .mode(mode16),
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^[^\\S\\r\\n\\u2028\\u2029]*\\[(?=\\w)")
            mode.excludeBegin = true
            mode.end = .regex("\\]")
            mode.excludeEnd = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "new return throw await else"
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.begin = .regex("([a-zA-Z]\\w*(<[a-zA-Z]\\w*(\\s*,\\s*[a-zA-Z]\\w*)*>)?(\\[\\])?\\s+)+[a-zA-Z]\\w*\\s*(<[^<>=]+>\\s*)?\\(")
            mode.returnBegin = true
            mode.end = .regex("\\s*[{;=]")
            mode.excludeEnd = true
            mode.keywords = keywords1
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "public private protected static internal protected abstract async extern override unsafe virtual new sealed partial"
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[a-zA-Z]\\w*\\s*(<[^<>=]+>\\s*)?\\(")
                    mode.returnBegin = true
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("title")
                            mode.begin = .regex("[a-zA-Z]\\w*")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode16),
                    ]
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.match = .regex("\\(\\)")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.keywords = keywords1
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode13),
                        .mode(mode2),
                    ]
                    return mode
                }()),
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("@[a-zA-Z]\\w*")
            mode.relevance = 0
            return mode
        }()),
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
        .mode(mode3),
        .mode(mode4),
    ]

    mode3.scope = .single("doctag")
    mode3.begin = .regex("[ ]*(?=(TODO|FIXME|NOTE|BUG|OPTIMIZE|HACK|XXX):)")
    mode3.end = .regex("(TODO|FIXME|NOTE|BUG|OPTIMIZE|HACK|XXX):")
    mode3.excludeBegin = true
    mode3.relevance = 0

    mode4.begin = .regex("[ ]+((?:I|a|is|so|us|to|at|if|in|it|on|[A-Za-z]+['](d|ve|re|ll|t|s|n)|[A-Za-z]+[-][a-z]+|[A-Za-z][a-z]{2,})[.]?[\\:]?([.][ ]|[ ])){3}")

    mode5.variants = [
        {
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"\"\"(\"*)(?!\")(?:(?!\"\"\"\\1(?!\"))[\\s\\S])*?\"\"\"\\1(?!\")")
            return mode
        }(),
        mode6,
        mode7,
        mode14,
        mode11,
        mode12,
    ]

    mode6.scope = .single("string")
    mode6.begin = .regex("\\$@\"")
    mode6.end = .regex("\"")
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\{\\{")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\}\\}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\"\"")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("subst")
            mode.begin = .regex("\\{")
            mode.end = .regex("\\}")
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode6),
                .mode(mode7),
                .mode(mode14),
                .mode(mode11),
                .mode(mode12),
                .mode(mode13),
                .mode(mode2),
            ]
            return mode
        }()),
    ]

    mode7.scope = .single("string")
    mode7.begin = .regex("\\$\"")
    mode7.end = .regex("\"")
    mode7.illegal = .regex("\\n")
    mode7.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\{\\{")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\}\\}")
            return mode
        }()),
        .mode(mode8),
        .mode(mode9),
    ]

    mode8.begin = .regex("\\\\[\\s\\S]")
    mode8.relevance = 0

    mode9.scope = .single("subst")
    mode9.begin = .regex("\\{")
    mode9.end = .regex("\\}")
    mode9.keywords = keywords1
    mode9.illegal = .regex("\\n")
    mode9.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\\$@\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\{\\{")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\}\\}")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\"\"")
                    return mode
                }()),
                .mode(mode9),
            ]
            mode.illegal = .regex("\\n")
            return mode
        }()),
        .mode(mode7),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("@\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode(mode10),
            ]
            mode.illegal = .regex("\\n")
            return mode
        }()),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*")
            mode.end = .regex("\\*/")
            mode.contains = [
                .mode(mode3),
                .mode(mode4),
            ]
            mode.illegal = .regex("\\n")
            return mode
        }()),
    ]

    mode10.begin = .regex("\"\"")

    mode11.scope = .single("string")
    mode11.begin = .regex("'")
    mode11.end = .regex("'")
    mode11.illegal = .regex("\\n")
    mode11.contains = [
        .mode(mode8),
    ]

    mode12.scope = .single("string")
    mode12.begin = .regex("\"")
    mode12.end = .regex("\"")
    mode12.illegal = .regex("\\n")
    mode12.contains = [
        .mode(mode8),
    ]

    mode13.scope = .single("number")
    mode13.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[bB]_*[01](_*[01])*([uU][lL]?|[lL][uU]?)?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(-?)\\b0[xX]_*[a-fA-F0-9](_*[a-fA-F0-9])*([uU][lL]?|[lL][uU]?)?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(-?)(\\b\\d(_*\\d)*(\\.(\\d(_*\\d)*)?)?|\\.\\d(_*\\d)*)([eE][-+]?\\d(_*\\d)*)?([fFdDmM]|[uU][lL]?|[lL][uU]?)?")
            return mode
        }(),
    ]
    mode13.relevance = 0

    mode14.scope = .single("string")
    mode14.begin = .regex("@\"")
    mode14.end = .regex("\"")
    mode14.contains = [
        .mode(mode10),
    ]

    mode15.scope = .single("title")
    mode15.begin = .regex("[a-zA-Z](\\.?\\w)*")
    mode15.relevance = 0

    mode16.begin = .regex("<")
    mode16.end = .regex(">")
    mode16.contains = [
        .mode({
            let mode = Mode()
            mode.beginKeywords = "in out"
            return mode
        }()),
        .mode(mode15),
    ]

    return lang
}

/// Register csharp language
public extension HighlightJS {
    func registerCsharp() {
        registerLanguage("csharp", definition: csharpLanguage)
    }
}
