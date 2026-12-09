// Auto-generated from highlight.js
// Language: wasm

import Foundation

/// wasm language definition
public func wasmLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "WebAssembly"
    lang.keywords = .grouped(["$pattern": "[\\w.]+" as Any, "keyword": ["anyfunc", "block", "br", "br_if", "br_table", "call", "call_indirect", "data", "drop", "elem", "else", "end", "export", "func", "global.get", "global.set", "local.get", "local.set", "local.tee", "get_global", "get_local", "global", "if", "import", "local", "loop", "memory", "memory.grow", "memory.size", "module", "mut", "nop", "offset", "param", "result", "return", "select", "set_global", "set_local", "start", "table", "tee_local", "then", "type", "unreachable"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex(";;")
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
            mode.begin = .regex("\\(;")
            mode.end = .regex(";\\)")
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
                .selfReference,
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("(?:offset|align)"), .regex("\\s*"), .regex("=")])
            mode.scope = .multi([1: "keyword", 3: "operator"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.begin = .regex("\\$[\\w_]+")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("(\\((?!;)|\\))+")
            mode.scope = .single("punctuation")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("(?:func|call|call_indirect)"), .regex("\\s+"), .regex("\\$[^\\s)]+")])
            mode.scope = .multi([1: "keyword", 3: "title.function"])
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
        .mode({
            let mode = Mode()
            mode.match = .regex("(i32|i64|f32|f64)(?!\\.)")
            mode.scope = .single("type")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.match = .regex("\\b(f32|f64|i32|i64)(?:\\.(?:abs|add|and|ceil|clz|const|convert_[su]\\/i(?:32|64)|copysign|ctz|demote\\/f64|div(?:_[su])?|eqz?|extend_[su]\\/i32|floor|ge(?:_[su])?|gt(?:_[su])?|le(?:_[su])?|load(?:(?:8|16|32)_[su])?|lt(?:_[su])?|max|min|mul|nearest|neg?|or|popcnt|promote\\/f32|reinterpret\\/[fi](?:32|64)|rem_[su]|rot[lr]|shl|shr_[su]|store(?:8|16|32)?|sqrt|sub|trunc(?:_[su]\\/f(?:32|64))?|wrap\\/i64|xor))\\b")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.relevance = 0
            mode.match = .regex("[+-]?\\b(?:\\d(?:_?\\d)*(?:\\.\\d(?:_?\\d)*)?(?:[eE][+-]?\\d(?:_?\\d)*)?|0x[\\da-fA-F](?:_?[\\da-fA-F])*(?:\\.[\\da-fA-F](?:_?[\\da-fA-D])*)?(?:[pP][+-]?\\d(?:_?\\d)*)?)\\b|\\binf\\b|\\bnan(?::0x[\\da-fA-F](?:_?[\\da-fA-D])*)?\\b")
            return mode
        }()),
    ]

    return lang
}

/// Register wasm language
public extension HighlightJS {
    func registerWasm() {
        registerLanguage("wasm", definition: wasmLanguage)
    }
}
