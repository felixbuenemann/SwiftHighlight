// Auto-generated from highlight.js
// Language: typescript

import Foundation

/// typescript language definition
public func typescriptLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z$_][0-9A-Za-z$_]*" as Any, "keyword": ["as", "in", "of", "if", "for", "while", "finally", "var", "new", "function", "do", "return", "else", "break", "catch", "instanceof", "with", "throw", "case", "default", "try", "switch", "continue", "typeof", "delete", "let", "yield", "const", "class", "debugger", "async", "await", "static", "import", "from", "export", "extends", "using", "type", "interface", "public", "private", "protected", "implements", "declare", "abstract", "readonly", "enum", "override", "satisfies"] as Any, "literal": ["true", "false", "null", "undefined", "NaN", "Infinity"] as Any, "built_in": ["setInterval", "setTimeout", "clearInterval", "clearTimeout", "require", "exports", "eval", "isFinite", "isNaN", "parseFloat", "parseInt", "decodeURI", "decodeURIComponent", "encodeURI", "encodeURIComponent", "escape", "unescape", "Object", "Function", "Boolean", "Symbol", "Math", "Date", "Number", "BigInt", "String", "RegExp", "Array", "Float32Array", "Float64Array", "Int8Array", "Uint8Array", "Uint8ClampedArray", "Int16Array", "Int32Array", "Uint16Array", "Uint32Array", "BigInt64Array", "BigUint64Array", "Set", "Map", "WeakSet", "WeakMap", "ArrayBuffer", "SharedArrayBuffer", "Atomics", "DataView", "JSON", "Promise", "Generator", "GeneratorFunction", "AsyncFunction", "Reflect", "Proxy", "Intl", "WebAssembly", "Error", "EvalError", "InternalError", "RangeError", "ReferenceError", "SyntaxError", "TypeError", "URIError", "any", "void", "number", "boolean", "string", "object", "never", "symbol", "bigint", "unknown"] as Any, "variable.language": ["arguments", "this", "super", "console", "window", "document", "localStorage", "sessionStorage", "module", "self", "global"] as Any])

    lang.name = "TypeScript"
    lang.aliases = ["ts", "tsx", "mts", "cts"]
    lang.keywords = keywords1
    lang.illegal = .regex("#(?![$_A-Za-z])")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#![ ]*\\/")
            mode.end = .regex("$")
            mode.relevance = 0
            mode.onBegin = GrammarCallbacks.shebang
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.relevance = 10
            mode.match = .regex("^[^\\S\\r\\n\\u2028\\u2029]*['\"]use strict['\"]")
            return mode
        }()),
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode12),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\$\\d+")
            return mode
        }()),
        .mode(mode10),
        .mode(mode13),
        .mode(mode14),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("const|var|let"), .regex("\\s+"), .regex("[A-Za-z$_][0-9A-Za-z$_]*"), .regex("\\s*"), .regex("=\\s*"), .regex("(async\\s*)?"), .regex("(?=(\\([^()]*(\\([^()]*(\\([^()]*\\)[^()]*)*\\)[^()]*)*\\)|[a-zA-Z_]\\w*)\\s*=>)")])
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "async" as Any])
            mode.scope = .multi([1: "keyword", 3: "title.function"])
            mode.contains = [
                .mode(mode15),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(!|!=|!==|%|%=|&|&&|&=|\\*|\\*=|\\+|\\+=|,|-|-=|/=|/|:|;|<<|<<=|<=|<|===|==|=|>>>=|>>=|>=|>>>|>>|>|\\?|\\[|\\{|\\(|\\^|\\^=|\\||\\|=|\\|\\||~|\\b(case|return|throw)\\b)\\s*")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "return throw case" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode12),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("regexp")
                    mode.begin = .regex("\\/(?=[^/\\n]*\\/)")
                    mode.end = .regex("\\/[gimuy]*")
                    mode.contains = [
                        .mode(mode2),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\[")
                            mode.end = .regex("\\]")
                            mode.relevance = 0
                            mode.contains = [
                                .mode(mode2),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("function")
                    mode.begin = .regex("(\\([^()]*(\\([^()]*(\\([^()]*\\)[^()]*)*\\)[^()]*)*\\)|[a-zA-Z_]\\w*)\\s*=>")
                    mode.returnBegin = true
                    mode.end = .regex("\\s*=>")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("params")
                            mode.variants = [
                                {
                                    let mode = Mode()
                                    mode.begin = .regex("[a-zA-Z_]\\w*")
                                    mode.relevance = 0
                                    return mode
                                }(),
                                {
                                    let mode = Mode()
                                    mode.scope = .single("")
                                    mode.begin = .regex("\\(\\s*\\)")
                                    mode.skip = true
                                    return mode
                                }(),
                                {
                                    let mode = Mode()
                                    mode.begin = .regex("(\\s*)\\(")
                                    mode.end = .regex("\\)")
                                    mode.excludeBegin = true
                                    mode.excludeEnd = true
                                    mode.keywords = keywords1
                                    mode.contains = [
                                        .mode(mode12),
                                        .mode(mode1),
                                        .mode(mode3),
                                        .mode(mode4),
                                        .mode(mode6),
                                        .mode(mode7),
                                        .mode(mode8),
                                        .mode(mode9),
                                        .mode(mode10),
                                        .mode(mode11),
                                        .mode(mode16),
                                        .mode(mode17),
                                        .mode(mode13),
                                        .mode(mode14),
                                        .mode(mode18),
                                    ]
                                    return mode
                                }(),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex(",")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.match = .regex("\\s+")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.begin = .regex("<>")
                            mode.end = .regex("</>")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("<[A-Za-z0-9\\\\._:-]+\\s*\\/>")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.begin = .regex("<[A-Za-z0-9\\\\._:-]+")
                            mode.onBegin = GrammarCallbacks.jsxTag
                            mode.end = .regex("\\/[A-Za-z0-9\\\\._:-]+>|\\/>")
                            return mode
                        }(),
                    ]
                    mode.subLanguage = .single("xml")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("<[A-Za-z0-9\\\\._:-]+")
                            mode.end = .regex("\\/[A-Za-z0-9\\\\._:-]+>|\\/>")
                            mode.skip = true
                            mode.contains = [
                                .selfReference,
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .array([.regex("function"), .regex("\\s+"), .regex("[A-Za-z$_][0-9A-Za-z$_]*"), .regex("(?=\\s*<)")])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("function"), .regex("\\s+"), .regex("[A-Za-z$_][0-9A-Za-z$_]*"), .regex("(?=\\s*\\()")])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("function"), .regex("\\s*(?=\\()")])
                    return mode
                }(),
            ]
            mode.scope = .multi([1: "keyword", 3: "title.function"])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("<")
                    mode.end = .regex(">")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z$_][0-9A-Za-z$_]*" as Any, "keyword": ["as", "in", "of", "if", "for", "while", "finally", "var", "new", "function", "do", "return", "else", "break", "catch", "instanceof", "with", "throw", "case", "default", "try", "switch", "continue", "typeof", "delete", "let", "yield", "const", "class", "debugger", "async", "await", "static", "import", "from", "export", "extends", "using", "type", "interface", "public", "private", "protected", "implements", "declare", "abstract", "readonly", "enum", "override", "satisfies"] as Any, "literal": ["true", "false", "null", "undefined", "NaN", "Infinity"] as Any, "built_in": ["setInterval", "setTimeout", "clearInterval", "clearTimeout", "require", "exports", "eval", "isFinite", "isNaN", "parseFloat", "parseInt", "decodeURI", "decodeURIComponent", "encodeURI", "encodeURIComponent", "escape", "unescape", "Object", "Function", "Boolean", "Symbol", "Math", "Date", "Number", "BigInt", "String", "RegExp", "Array", "Float32Array", "Float64Array", "Int8Array", "Uint8Array", "Uint8ClampedArray", "Int16Array", "Int32Array", "Uint16Array", "Uint32Array", "BigInt64Array", "BigUint64Array", "Set", "Map", "WeakSet", "WeakMap", "ArrayBuffer", "SharedArrayBuffer", "Atomics", "DataView", "JSON", "Promise", "Generator", "GeneratorFunction", "AsyncFunction", "Reflect", "Proxy", "Intl", "WebAssembly", "Error", "EvalError", "InternalError", "RangeError", "ReferenceError", "SyntaxError", "TypeError", "URIError", "any", "void", "number", "boolean", "string", "object", "never", "symbol", "bigint", "unknown"] as Any, "variable.language": ["arguments", "this", "super", "console", "window", "document", "localStorage", "sessionStorage", "module", "self", "global"] as Any])
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.match = .regex("=>")
                            return mode
                        }()),
                        .mode(mode1),
                        .mode(mode3),
                        .mode(mode8),
                        .mode(mode13),
                        .selfReference,
                    ]
                    return mode
                }()),
                .mode(mode15),
            ]
            mode.illegal = .regex("%")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "while if switch catch for"
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\b(?!function)[a-zA-Z_]\\w*\\([^()]*(\\([^()]*(\\([^()]*\\)[^()]*)*\\)[^()]*)*\\)\\s*\\{")
            mode.returnBegin = true
            mode.contains = [
                .mode(mode15),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[A-Za-z$_][0-9A-Za-z$_]*")
                    mode.relevance = 0
                    mode.scope = .single("title.function")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\.\\.\\.")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\.(?=[A-Za-z$_][0-9A-Za-z$_]*(?![0-9A-Za-z$_(]))")
            mode.end = .regex("[A-Za-z$_][0-9A-Za-z$_]*")
            mode.excludeBegin = true
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "prototype" as Any])
            mode.scope = .single("property")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\$[A-Za-z$_][0-9A-Za-z$_]*")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\bconstructor(?=\\s*\\()")])
            mode.scope = .multi([1: "title.function"])
            mode.contains = [
                .mode(mode15),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\b(?!setInterval\\s*\\(|setTimeout\\s*\\(|clearInterval\\s*\\(|clearTimeout\\s*\\(|require\\s*\\(|exports\\s*\\(|eval\\s*\\(|isFinite\\s*\\(|isNaN\\s*\\(|parseFloat\\s*\\(|parseInt\\s*\\(|decodeURI\\s*\\(|decodeURIComponent\\s*\\(|encodeURI\\s*\\(|encodeURIComponent\\s*\\(|escape\\s*\\(|unescape\\s*\\(|super\\s*\\(|import\\s*\\(|await\\s*\\()[A-Za-z$_][0-9A-Za-z$_]*(?=\\s*\\()")
            mode.scope = .single("title.function")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.relevance = 0
            mode.match = .regex("\\b[A-Z][A-Z_0-9]+\\b")
            mode.scope = .single("variable.constant")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .array([.regex("class"), .regex("\\s+"), .regex("[A-Za-z$_][0-9A-Za-z$_]*"), .regex("\\s+"), .regex("extends"), .regex("\\s+"), .regex("[A-Za-z$_][0-9A-Za-z$_]*(\\.[A-Za-z$_][0-9A-Za-z$_]*)*")])
                    mode.scope = .multi([1: "keyword", 3: "title.class", 5: "keyword", 7: "title.class.inherited"])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("class"), .regex("\\s+"), .regex("[A-Za-z$_][0-9A-Za-z$_]*")])
                    mode.scope = .multi([1: "keyword", 3: "title.class"])
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("get|set"), .regex("\\s+"), .regex("[A-Za-z$_][0-9A-Za-z$_]*"), .regex("(?=\\()")])
            mode.scope = .multi([1: "keyword", 3: "title.function"])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\(\\)")
                    return mode
                }()),
                .mode(mode15),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\$[(.]")
            return mode
        }()),
        .mode(mode17),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("namespace"), .regex("\\s+"), .regex("[a-zA-Z]\\w*")])
            mode.beginScope = .multi([1: "keyword", 3: "title.class"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "interface"
            mode.end = .regex("\\{")
            mode.excludeEnd = true
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "interface extends" as Any, "built_in": ["any", "void", "number", "boolean", "string", "object", "never", "symbol", "bigint", "unknown"] as Any])
            mode.contains = [
                .mode(mode13),
            ]
            return mode
        }()),
        .mode(mode18),
    ]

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

    mode4.begin = .regex(".?html`")
    mode4.starts = {
        let mode = Mode()
        mode.end = .regex("`")
        mode.returnEnd = false
        mode.contains = [
            .mode(mode2),
            .mode(mode5),
        ]
        mode.subLanguage = .single("xml")
        return mode
    }()

    mode5.scope = .single("subst")
    mode5.begin = .regex("\\$\\{")
    mode5.end = .regex("\\}")
    mode5.keywords = keywords1
    mode5.contains = [
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
    ]

    mode6.begin = .regex(".?css`")
    mode6.starts = {
        let mode = Mode()
        mode.end = .regex("`")
        mode.returnEnd = false
        mode.contains = [
            .mode(mode2),
            .mode(mode5),
        ]
        mode.subLanguage = .single("css")
        return mode
    }()

    mode7.begin = .regex(".?gql`")
    mode7.starts = {
        let mode = Mode()
        mode.end = .regex("`")
        mode.returnEnd = false
        mode.contains = [
            .mode(mode2),
            .mode(mode5),
        ]
        mode.subLanguage = .single("graphql")
        return mode
    }()

    mode8.scope = .single("string")
    mode8.begin = .regex("`")
    mode8.end = .regex("`")
    mode8.contains = [
        .mode(mode2),
        .mode(mode5),
    ]

    mode9.match = .regex("\\$\\d+")

    mode10.scope = .single("number")
    mode10.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("(\\b(0|[1-9](_?[0-9])*|0[0-7]*[89][0-9]*)((\\.([0-9](_?[0-9])*))|\\.)?|(\\.([0-9](_?[0-9])*)))[eE][+-]?([0-9](_?[0-9])*)\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b(0|[1-9](_?[0-9])*|0[0-7]*[89][0-9]*)\\b((\\.([0-9](_?[0-9])*))\\b|\\.)?|(\\.([0-9](_?[0-9])*))\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b(0|[1-9](_?[0-9])*)n\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[xX][0-9a-fA-F](_?[0-9a-fA-F])*n?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[bB][0-1](_?[0-1])*n?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[oO][0-7](_?[0-7])*n?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[0-7]+n?\\b")
            return mode
        }(),
    ]
    mode10.relevance = 0

    mode11.begin = .regex("\\{")
    mode11.end = .regex("\\}")
    mode11.keywords = keywords1
    mode11.contains = [
        .selfReference,
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
    ]

    mode12.scope = .single("comment")
    mode12.variants = [
        {
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\/\\*\\*(?!\\/)")
            mode.end = .regex("\\*/")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("(?=@[A-Za-z]+)")
                    mode.relevance = 0
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("doctag")
                            mode.begin = .regex("@[A-Za-z]+")
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("type")
                            mode.begin = .regex("\\{")
                            mode.end = .regex("\\}")
                            mode.excludeEnd = true
                            mode.excludeBegin = true
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("variable")
                            mode.begin = .regex("[A-Za-z$_][0-9A-Za-z$_]*(?=\\s*(-)|$)")
                            mode.endsParent = true
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("(?=[^\\n])\\s")
                            mode.relevance = 0
                            return mode
                        }()),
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
            mode.relevance = 0
            return mode
        }(),
        {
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

    mode13.relevance = 0
    mode13.match = .regex("(?:\\bJSON|\\b[A-Z][a-z]+([A-Z][a-z]*|\\d[a-z]+|\\d)*|\\b[A-Z]{2,}([A-Z][a-z]+|\\d)+([A-Z][a-z]*)*|\\b[A-Z]{2,}[a-z]+([A-Z][a-z]+|\\d)*([A-Z][a-z]*)*)")
    mode13.scope = .single("title.class")
    mode13.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "_": ["Object", "Function", "Boolean", "Symbol", "Math", "Date", "Number", "BigInt", "String", "RegExp", "Array", "Float32Array", "Float64Array", "Int8Array", "Uint8Array", "Uint8ClampedArray", "Int16Array", "Int32Array", "Uint16Array", "Uint32Array", "BigInt64Array", "BigUint64Array", "Set", "Map", "WeakSet", "WeakMap", "ArrayBuffer", "SharedArrayBuffer", "Atomics", "DataView", "JSON", "Promise", "Generator", "GeneratorFunction", "AsyncFunction", "Reflect", "Proxy", "Intl", "WebAssembly", "Error", "EvalError", "InternalError", "RangeError", "ReferenceError", "SyntaxError", "TypeError", "URIError"] as Any])

    mode14.scope = .single("attr")
    mode14.match = .regex("[A-Za-z$_][0-9A-Za-z$_]*(?=:)")
    mode14.relevance = 0

    mode15.scope = .single("params")
    mode15.begin = .regex("(\\s*)\\(")
    mode15.end = .regex("\\)")
    mode15.excludeBegin = true
    mode15.excludeEnd = true
    mode15.keywords = keywords1
    mode15.contains = [
        .mode(mode12),
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode16),
        .mode(mode17),
        .mode(mode13),
        .mode(mode14),
        .mode(mode18),
    ]

    mode16.begin = .regex("(\\s*)\\(")
    mode16.end = .regex("\\)")
    mode16.keywords = keywords1
    mode16.contains = [
        .selfReference,
        .mode(mode12),
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
    ]

    mode17.scope = .single("meta")
    mode17.begin = .regex("@[A-Za-z$_][0-9A-Za-z$_]*")

    mode18.scope = .single("attr")
    mode18.match = .regex("[A-Za-z$_][0-9A-Za-z$_]*(?=\\s*\\?:)")
    mode18.relevance = 0

    return lang
}

/// Register typescript language
public extension HighlightJS {
    func registerTypescript() {
        registerLanguage("typescript", definition: typescriptLanguage)
    }
}
