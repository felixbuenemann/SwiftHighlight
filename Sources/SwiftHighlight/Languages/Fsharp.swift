// Auto-generated from highlight.js
// Language: fsharp

import Foundation

/// fsharp language definition
public func fsharpLanguage(_ hljs: HighlightJS) -> Language {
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
    let mode17 = Mode()
    let mode18 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["abstract", "and", "as", "assert", "base", "begin", "class", "default", "delegate", "do", "done", "downcast", "downto", "elif", "else", "end", "exception", "extern", "finally", "fixed", "for", "fun", "function", "global", "if", "in", "inherit", "inline", "interface", "internal", "lazy", "let", "match", "member", "module", "mutable", "namespace", "new", "of", "open", "or", "override", "private", "public", "rec", "return", "static", "struct", "then", "to", "try", "type", "upcast", "use", "val", "void", "when", "while", "with", "yield"] as Any, "literal": ["true", "false", "null", "Some", "None", "Ok", "Error", "infinity", "infinityf", "nan", "nanf"] as Any, "built_in": ["not", "ref", "raise", "reraise", "dict", "readOnlyDict", "set", "get", "enum", "sizeof", "typeof", "typedefof", "nameof", "nullArg", "invalidArg", "invalidOp", "id", "fst", "snd", "ignore", "lock", "using", "box", "unbox", "tryUnbox", "printf", "printfn", "sprintf", "eprintf", "eprintfn", "fprintf", "fprintfn", "failwith", "failwithf"] as Any, "variable.constant": ["__LINE__", "__SOURCE_DIRECTORY__", "__SOURCE_FILE__"] as Any])

    lang.name = "F#"
    lang.aliases = ["fs", "f#"]
    lang.keywords = keywords1
    lang.illegal = .regex("\\/\\*")
    lang.classNameAliases = ["computation-expression": "keyword"]
    lang.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("\\$\"\"\"")
                    mode.end = .regex("\"\"\"")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.match = .regex("\\{\\{")
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.match = .regex("\\}\\}")
                            return mode
                        }()),
                        .mode(mode2),
                    ]
                    mode.relevance = 2
                    return mode
                }(),
                mode3,
                mode5,
                mode18,
                mode6,
                mode7,
                mode8,
            ]
            return mode
        }()),
        .mode(mode9),
        .mode(mode10),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("(^|\\s+)"), .regex("type"), .regex("\\s+"), .regex("[a-zA-Z_](\\w|')*")])
            mode.beginScope = .multi([2: "keyword", 4: "title.class"])
            mode.end = .regex("(?=\\(|=|$)")
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode9),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("")
                    mode.begin = .regex("``")
                    mode.end = .regex("``")
                    return mode
                }()),
                .mode(mode12),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("operator")
                    mode.match = .regex("<|>")
                    return mode
                }()),
                .mode(mode11),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("\\[<")
            mode.end = .regex(">\\]")
            mode.relevance = 2
            mode.contains = [
                .mode(mode10),
                .mode(mode18),
                .mode(mode6),
                .mode(mode7),
                .mode(mode8),
                .mode(mode16),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\bof\\b(?=\\s*(?:\\w|'|\\^|#|``|\\(|\\{\\|))")
            mode.beginScope = .single("keyword")
            mode.end = .regex("(?=(?:\\n|=))")
            mode.relevance = 0
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["abstract", "and", "as", "assert", "base", "begin", "class", "default", "delegate", "do", "done", "downcast", "downto", "elif", "else", "end", "exception", "extern", "finally", "fixed", "for", "fun", "function", "global", "if", "in", "inherit", "inline", "interface", "internal", "lazy", "let", "match", "member", "module", "mutable", "namespace", "new", "of", "open", "or", "override", "private", "public", "rec", "return", "static", "struct", "then", "to", "try", "type", "upcast", "use", "val", "void", "when", "while", "with", "yield"] as Any, "literal": ["true", "false", "null", "Some", "None", "Ok", "Error", "infinity", "infinityf", "nan", "nanf"] as Any, "built_in": ["not", "ref", "raise", "reraise", "dict", "readOnlyDict", "set", "get", "enum", "sizeof", "typeof", "typedefof", "nameof", "nullArg", "invalidArg", "invalidOp", "id", "fst", "snd", "ignore", "lock", "using", "box", "unbox", "tryUnbox", "printf", "printfn", "sprintf", "eprintf", "eprintfn", "fprintf", "fprintfn", "failwith", "failwithf"] as Any, "variable.constant": ["__LINE__", "__SOURCE_DIRECTORY__", "__SOURCE_FILE__"] as Any, "type": ["bool", "byte", "sbyte", "int8", "int16", "int32", "uint8", "uint16", "uint32", "int", "uint", "int64", "uint64", "nativeint", "unativeint", "decimal", "float", "double", "float32", "single", "char", "string", "unit", "bigint", "option", "voption", "list", "array", "seq", "byref", "exn", "inref", "nativeptr", "obj", "outref", "voidptr", "Result"] as Any])
            mode.contains = [
                .mode(mode9),
                .mode(mode12),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("")
                    mode.begin = .regex("``")
                    mode.end = .regex("``")
                    return mode
                }()),
                .mode(mode13),
            ]
            return mode
        }()),
        .mode(mode11),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode12),
        .mode(mode17),
    ]

    mode1.scope = .single("keyword")
    mode1.match = .regex("\\b(yield|return|let|do|match|use)!")

    mode2.scope = .single("subst")
    mode2.begin = .regex("\\{")
    mode2.end = .regex("\\}")
    mode2.keywords = keywords1
    mode2.contains = [
        .mode(mode3),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode1),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode12),
        .mode(mode17),
    ]

    mode3.scope = .single("string")
    mode3.begin = .regex("(\\$@|@\\$)\"")
    mode3.end = .regex("\"")
    mode3.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("\\{\\{")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\}\\}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\"\"")
            return mode
        }()),
        .mode(mode4),
        .mode(mode2),
    ]

    mode4.begin = .regex("\\\\[\\s\\S]")
    mode4.relevance = 0

    mode5.scope = .single("string")
    mode5.begin = .regex("\\$\"")
    mode5.end = .regex("\"")
    mode5.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("\\{\\{")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\}\\}")
            return mode
        }()),
        .mode(mode4),
        .mode(mode2),
    ]

    mode6.scope = .single("string")
    mode6.begin = .regex("@\"")
    mode6.end = .regex("\"")
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("\"\"")
            return mode
        }()),
        .mode(mode4),
    ]

    mode7.scope = .single("string")
    mode7.begin = .regex("\"")
    mode7.end = .regex("\"")
    mode7.contains = [
        .mode(mode4),
    ]

    mode8.scope = .single("string")
    mode8.match = .regex("'(?:[^\\\\']|\\\\(?:.|\\d{3}|x[a-fA-F\\d]{2}|u[a-fA-F\\d]{4}|U[a-fA-F\\d]{8}))'")

    mode9.variants = [
        {
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\(\\*(?!\\))")
            mode.end = .regex("\\*\\)")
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
        {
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
        }(),
    ]

    mode10.scope = .single("variable")
    mode10.begin = .regex("``")
    mode10.end = .regex("``")

    mode11.begin = .regex(":(?=\\s*(?:\\w|'|\\^|#|``|\\(|\\{\\|))")
    mode11.beginScope = .single("operator")
    mode11.end = .regex("(?=(?:\\n|=))")
    mode11.relevance = 0
    mode11.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["abstract", "and", "as", "assert", "base", "begin", "class", "default", "delegate", "do", "done", "downcast", "downto", "elif", "else", "end", "exception", "extern", "finally", "fixed", "for", "fun", "function", "global", "if", "in", "inherit", "inline", "interface", "internal", "lazy", "let", "match", "member", "module", "mutable", "namespace", "new", "of", "open", "or", "override", "private", "public", "rec", "return", "static", "struct", "then", "to", "try", "type", "upcast", "use", "val", "void", "when", "while", "with", "yield"] as Any, "literal": ["true", "false", "null", "Some", "None", "Ok", "Error", "infinity", "infinityf", "nan", "nanf"] as Any, "built_in": ["not", "ref", "raise", "reraise", "dict", "readOnlyDict", "set", "get", "enum", "sizeof", "typeof", "typedefof", "nameof", "nullArg", "invalidArg", "invalidOp", "id", "fst", "snd", "ignore", "lock", "using", "box", "unbox", "tryUnbox", "printf", "printfn", "sprintf", "eprintf", "eprintfn", "fprintf", "fprintfn", "failwith", "failwithf"] as Any, "variable.constant": ["__LINE__", "__SOURCE_DIRECTORY__", "__SOURCE_FILE__"] as Any, "type": ["bool", "byte", "sbyte", "int8", "int16", "int32", "uint8", "uint16", "uint32", "int", "uint", "int64", "uint64", "nativeint", "unativeint", "decimal", "float", "double", "float32", "single", "char", "string", "unit", "bigint", "option", "voption", "list", "array", "seq", "byref", "exn", "inref", "nativeptr", "obj", "outref", "voidptr", "Result"] as Any])
    mode11.contains = [
        .mode(mode9),
        .mode(mode12),
        .mode({
            let mode = Mode()
            mode.scope = .single("")
            mode.begin = .regex("``")
            mode.end = .regex("``")
            return mode
        }()),
        .mode(mode13),
    ]

    mode12.scope = .single("symbol")
    mode12.variants = [
        {
            let mode = Mode()
            mode.match = .regex("\\B('|\\^)``.*?``")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\B('|\\^)[a-zA-Z_]\\w*")
            return mode
        }(),
    ]
    mode12.relevance = 0

    mode13.scope = .single("operator")
    mode13.match = .regex("(?:(?:(?:[!%&\\*\\+\\-\\/<>@\\^\\|~\\?]|\\.)(?=(?:[!%&\\*\\+\\-\\/<>@\\^\\|~\\?]|\\.))(?:[!%&\\*\\+\\-\\/<>@\\^\\|~\\?]|\\.)*|[!%&\\*\\+\\-\\/<>@\\^\\|~\\?]+)|:\\?>|:\\?|:>|:=|::?|\\$)")
    mode13.relevance = 0

    mode14.scope = .single("computation-expression")
    mode14.match = .regex("\\b[_a-z]\\w*(?=\\s*\\{)")

    mode15.begin = .array([.regex("^\\s*"), .regex("#(?:if|else|endif|line|nowarn|light|r|i|I|load|time|help|quit)"), .regex("\\b")])
    mode15.beginScope = .multi([2: "meta"])
    mode15.end = .regex("(?=\\s|$)")

    mode16.variants = [
        {
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\b(0b[01]+)")
            mode.relevance = 0
            return mode
        }(),
        {
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            mode.relevance = 0
            return mode
        }(),
    ]

    mode17.scope = .single("operator")
    mode17.match = .regex("(?:(?:(?:[!%&\\*\\+\\-\\/<=>@\\^\\|~\\?]|\\.)(?=(?:[!%&\\*\\+\\-\\/<=>@\\^\\|~\\?]|\\.))(?:[!%&\\*\\+\\-\\/<=>@\\^\\|~\\?]|\\.)*|[!%&\\*\\+\\-\\/<=>@\\^\\|~\\?]+)|:\\?>|:\\?|:>|:=|::?|\\$)")
    mode17.relevance = 0

    mode18.scope = .single("string")
    mode18.begin = .regex("\"\"\"")
    mode18.end = .regex("\"\"\"")
    mode18.relevance = 2

    return lang
}

/// Register fsharp language
public extension HighlightJS {
    func registerFsharp() {
        registerLanguage("fsharp", definition: fsharpLanguage)
    }
}
