// Auto-generated from highlight.js
// Language: go

import Foundation

/// go language definition
public func goLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["break", "case", "chan", "const", "continue", "default", "defer", "else", "fallthrough", "for", "func", "go", "goto", "if", "import", "interface", "map", "package", "range", "return", "select", "struct", "switch", "type", "var"] as Any, "type": ["any", "bool", "byte", "comparable", "complex64", "complex128", "error", "float32", "float64", "int8", "int16", "int32", "int64", "string", "uint8", "uint16", "uint32", "uint64", "int", "uint", "uintptr", "rune"] as Any, "literal": ["true", "false", "iota", "nil"] as Any, "built_in": ["append", "cap", "clear", "close", "complex", "copy", "imag", "len", "make", "max", "min", "new", "panic", "print", "println", "real", "recover", "delete"] as Any])

    lang.name = "Go"
    lang.aliases = ["golang"]
    lang.keywords = keywords1
    lang.illegal = .regex("</")
    lang.contains = [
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
            mode.variants = [
                {
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"")
                    mode.illegal = .regex("\\n")
                    mode.contains = [
                        .mode(mode1),
                    ]
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("'")
                    mode.end = .regex("'")
                    mode.illegal = .regex("\\n")
                    mode.contains = [
                        .mode(mode1),
                    ]
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("`")
                    mode.end = .regex("`")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("-?\\b0[xX]\\.[a-fA-F0-9](_?[a-fA-F0-9])*[pP][+-]?\\d(_?\\d)*i?")
                    mode.relevance = 0
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("-?\\b0[xX](_?[a-fA-F0-9])+((\\.([a-fA-F0-9](_?[a-fA-F0-9])*)?)?[pP][+-]?\\d(_?\\d)*)?i?")
                    mode.relevance = 0
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("-?\\b0[oO](_?[0-7])*i?")
                    mode.relevance = 0
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("-?\\b0[bB](_?[01])*i?")
                    mode.relevance = 0
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("-?\\.\\d(_?\\d)*([eE][+-]?\\d(_?\\d)*)?i?")
                    mode.relevance = 0
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("-?\\b\\d(_?\\d)*(\\.(\\d(_?\\d)*)?)?([eE][+-]?\\d(_?\\d)*)?i?")
                    mode.relevance = 0
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex(":=")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.beginKeywords = "func"
            mode.end = .regex("\\s*(\\{|$)")
            mode.excludeEnd = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\((?=[^)]+\\)\\s*(?!func\\b)[a-zA-Z_]\\w*\\s*\\()")
                    mode.end = .regex("\\)")
                    mode.endsParent = false
                    mode.keywords = keywords1
                    mode.illegal = .regex("[\"']")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-zA-Z]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.endsParent = true
                    mode.keywords = keywords1
                    mode.illegal = .regex("[\"']")
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    mode1.begin = .regex("\\\\[\\s\\S]")
    mode1.relevance = 0

    return lang
}

/// Register go language
public extension HighlightJS {
    func registerGo() {
        registerLanguage("go", definition: goLanguage)
    }
}
