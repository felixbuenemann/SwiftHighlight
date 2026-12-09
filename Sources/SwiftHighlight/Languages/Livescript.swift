// Auto-generated from highlight.js
// Language: livescript

import Foundation

/// livescript language definition
public func livescriptLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["as", "in", "of", "if", "for", "while", "finally", "var", "new", "function", "do", "return", "else", "break", "catch", "instanceof", "with", "throw", "case", "default", "try", "switch", "continue", "typeof", "delete", "let", "yield", "const", "class", "debugger", "async", "await", "static", "import", "from", "export", "extends", "using", "then", "unless", "until", "loop", "by", "when", "and", "or", "is", "isnt", "not", "otherwise", "to", "til", "fallthrough", "enum", "native", "list", "map", "__hasProp", "__extends", "__slice", "__bind", "__indexOf"] as Any, "literal": ["true", "false", "null", "undefined", "NaN", "Infinity", "yes", "no", "on", "off", "it", "that", "void"] as Any, "built_in": ["setInterval", "setTimeout", "clearInterval", "clearTimeout", "require", "exports", "eval", "isFinite", "isNaN", "parseFloat", "parseInt", "decodeURI", "decodeURIComponent", "encodeURI", "encodeURIComponent", "escape", "unescape", "Object", "Function", "Boolean", "Symbol", "Math", "Date", "Number", "BigInt", "String", "RegExp", "Array", "Float32Array", "Float64Array", "Int8Array", "Uint8Array", "Uint8ClampedArray", "Int16Array", "Int32Array", "Uint16Array", "Uint32Array", "BigInt64Array", "BigUint64Array", "Set", "Map", "WeakSet", "WeakMap", "ArrayBuffer", "SharedArrayBuffer", "Atomics", "DataView", "JSON", "Promise", "Generator", "GeneratorFunction", "AsyncFunction", "Reflect", "Proxy", "Intl", "WebAssembly", "Error", "EvalError", "InternalError", "RangeError", "ReferenceError", "SyntaxError", "TypeError", "URIError", "npm", "print"] as Any])

    lang.name = "LiveScript"
    lang.aliases = ["ls"]
    lang.keywords = keywords1
    lang.illegal = .regex("\\/\\*")
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\/\\*")
            mode.end = .regex("\\*\\/")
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
        .mode(mode7),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(#=>|=>|\\|>>|-?->|!->)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.returnBegin = true
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.keywords = keywords1
                            mode.contains = [
                                .selfReference,
                                .mode(mode1),
                                .mode(mode2),
                                .mode(mode3),
                                .mode(mode6),
                                .mode(mode8),
                                .mode(mode9),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            mode.returnBegin = true
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("([A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*\\s*(?:=|:=)\\s*)?(\\(.*\\)\\s*)?\\B->\\*?")
                    mode.end = .regex("->\\*?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("([A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*\\s*(?:=|:=)\\s*)?!?(\\(.*\\)\\s*)?\\B[-~]{1,2}>\\*?")
                    mode.end = .regex("[-~]{1,2}>\\*?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("([A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*\\s*(?:=|:=)\\s*)?(\\(.*\\)\\s*)?\\B!?[-~]{1,2}>\\*?")
                    mode.end = .regex("!?[-~]{1,2}>\\*?")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .array([.regex("class\\s+"), .regex("[A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*"), .regex("\\s+extends\\s+"), .regex("[A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*")])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("class\\s+"), .regex("[A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*")])
                    return mode
                }(),
            ]
            mode.scope = .multi([2: "title.class", 4: "title.class.inherited"])
            mode.keywords = keywords1
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*:")
            mode.end = .regex(":")
            mode.returnBegin = true
            mode.returnEnd = true
            mode.relevance = 0
            return mode
        }()),
    ]

    mode1.scope = .single("number")
    mode1.begin = .regex("\\b(0b[01]+)")
    mode1.relevance = 0

    mode2.scope = .single("number")
    mode2.begin = .regex("(\\b0[xX][a-fA-F0-9_]+)|(\\b\\d(\\d|_\\d)*(\\.(\\d(\\d|_\\d)*)?)?(_*[eE]([-+]\\d(_\\d|\\d)*)?)?[_a-z]*)")
    mode2.relevance = 0
    mode2.starts = {
        let mode = Mode()
        mode.end = .regex("(\\s*/)?")
        mode.relevance = 0
        return mode
    }()

    mode3.scope = .single("string")
    mode3.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'''")
            mode.end = .regex("'''")
            mode.contains = [
                .mode(mode4),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.contains = [
                .mode(mode4),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
            mode.contains = [
                .mode(mode4),
                .mode(mode5),
                .mode(mode10),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode(mode4),
                .mode(mode5),
                .mode(mode10),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\\\")
            mode.end = .regex("(\\s|$)")
            mode.excludeEnd = true
            return mode
        }(),
    ]

    mode4.begin = .regex("\\\\[\\s\\S]")
    mode4.relevance = 0

    mode5.scope = .single("subst")
    mode5.begin = .regex("#\\{")
    mode5.end = .regex("\\}")
    mode5.keywords = keywords1
    mode5.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
    ]

    mode6.scope = .single("regexp")
    mode6.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("//")
            mode.end = .regex("//[gim]*")
            mode.contains = [
                .mode(mode5),
                .mode(mode7),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\/(?![ *])(?:[^\\\\\\/\\[\\n]|\\\\.|\\[(?:[^\\\\\\]\\[\\n]|\\\\.)*\\])*?\\/[gim]*(?=\\W)")
            return mode
        }(),
    ]

    mode7.scope = .single("comment")
    mode7.begin = .regex("#")
    mode7.end = .regex("$")
    mode7.contains = [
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

    mode8.begin = .regex("@[A-Za-z$_](?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*")

    mode9.begin = .regex("``")
    mode9.end = .regex("``")
    mode9.excludeBegin = true
    mode9.excludeEnd = true
    mode9.subLanguage = .single("javascript")

    mode10.scope = .single("subst")
    mode10.begin = .regex("#[A-Za-z$_]")
    mode10.end = .regex("(?:-[0-9A-Za-z$_]|[0-9A-Za-z$_])*")
    mode10.keywords = keywords1

    return lang
}

/// Register livescript language
public extension HighlightJS {
    func registerLivescript() {
        registerLanguage("livescript", definition: livescriptLanguage)
    }
}
