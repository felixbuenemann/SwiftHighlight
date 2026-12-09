// Auto-generated from highlight.js
// Language: oxygene

import Foundation

/// oxygene language definition
public func oxygeneLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "\\.?\\w+" as Any, "keyword": ["abstract", "add", "and", "array", "as", "asc", "asm", "aspect", "assembly", "async", "autoreleasepool", "await", "begin", "block", "break", "by", "case", "cdecl", "class", "const", "constructor", "continue", "copy", "create", "default", "delegate", "deprecated", "desc", "destructor", "dimension", "distinct", "div", "do", "downto", "dynamic", "each", "else", "empty", "end", "ensure", "enum", "equals", "event", "except", "exit", "extension", "external", "false", "field", "final", "finalization", "finalize", "finalizer", "finally", "flags", "for", "forward", "from", "function", "future", "global", "goto", "group", "has", "helper", "if", "implementation", "implements", "implies", "in", "index", "inherited", "initialization", "inline", "interface", "into", "invariants", "is", "iterator", "join", "lazy", "library", "lifetimestrategy", "locked", "locking", "loop", "mapped", "matching", "method", "mod", "module", "namespace", "nested", "new", "nil", "not", "notify", "nullable", "of", "old", "on", "operator", "optional", "or", "order", "otherwise", "out", "overload", "override", "packed", "parallel", "param", "params", "partial", "pascal", "pinned", "platform", "private", "procedure", "property", "protected", "public", "published", "queryable", "raise", "raises", "read", "readonly", "record", "reference", "register", "reintroduce", "remove", "repeat", "require", "required", "result", "reverse", "safecall", "sealed", "select", "selector", "self", "sequence", "set", "shl", "shr", "skip", "soft", "static", "stdcall", "step", "strict", "strong", "take", "then", "to", "true", "try", "tuple", "type", "unconstrained", "unit", "unmanaged", "unretained", "unsafe", "until", "uses", "using", "var", "virtual", "volatile", "weak", "where", "while", "with", "write", "xor", "yield"] as Any])

    lang.name = "Oxygene"
    lang.caseInsensitive = true
    lang.keywords = keywords1
    lang.illegal = .regex("(\\$[G-Zg-z]|\\/\\*|<\\/|=>|->)")
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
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
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\b\\d+(\\.\\d+)?")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "function constructor destructor procedure method"
            mode.end = .regex("[\\:;]")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "function constructor|10 destructor|10 procedure|10 method|10" as Any])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title.function")
                    mode.begin = .regex("[a-zA-Z]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode3),
                        .mode(mode4),
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode8),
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
            mode.scope = .single("punctuation")
            mode.match = .regex(";")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode1.scope = .single("comment")
    mode1.begin = .regex("\\{")
    mode1.end = .regex("\\}")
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
    mode1.relevance = 0

    mode2.scope = .single("comment")
    mode2.begin = .regex("\\(\\*")
    mode2.end = .regex("\\*\\)")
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
    mode2.relevance = 10

    mode3.scope = .single("string")
    mode3.beforeMatch = .regex("(?:^|[^#])")
    mode3.match = .regex("#+(\"+)(?!\")[\\s\\S]*?\\1(?!\")")

    mode4.scope = .single("string")
    mode4.begin = .regex("\\$\"")
    mode4.end = .regex("\"")
    mode4.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("\"\"")
            return mode
        }()),
    ]

    mode5.scope = .single("string")
    mode5.begin = .regex("\\$'")
    mode5.end = .regex("'")
    mode5.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("''")
            return mode
        }()),
    ]
    mode5.illegal = .regex("\\n")

    mode6.scope = .single("string")
    mode6.begin = .regex("\"")
    mode6.end = .regex("\"")
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("\"\"")
            return mode
        }()),
    ]

    mode7.scope = .single("string")
    mode7.begin = .regex("'")
    mode7.end = .regex("'")
    mode7.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("''")
            return mode
        }()),
    ]

    mode8.scope = .single("string")
    mode8.match = .regex("(#\\d+|#\\$[0-9a-fA-F]+)+")

    return lang
}

/// Register oxygene language
public extension HighlightJS {
    func registerOxygene() {
        registerLanguage("oxygene", definition: oxygeneLanguage)
    }
}
