// Auto-generated from highlight.js
// Language: rust

import Foundation

/// rust language definition
public func rustLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()

    lang.name = "Rust"
    lang.aliases = ["rs"]
    lang.keywords = .grouped(["$pattern": "[a-zA-Z]\\w*!?" as Any, "type": ["i8", "i16", "i32", "i64", "i128", "isize", "u8", "u16", "u32", "u64", "u128", "usize", "f16", "f32", "f64", "f128", "str", "char", "bool", "Box", "Option", "Result", "String", "Vec"] as Any, "keyword": ["abstract", "as", "async", "await", "become", "box", "break", "const", "continue", "crate", "do", "dyn", "else", "enum", "extern", "final", "fn", "for", "if", "impl", "in", "let", "loop", "macro", "match", "mod", "move", "mut", "override", "priv", "pub", "raw", "ref", "return", "self", "Self", "static", "struct", "super", "trait", "try", "type", "typeof", "union", "unsafe", "unsized", "use", "virtual", "where", "while", "yield"] as Any, "literal": ["true", "false", "Some", "None", "Ok", "Err"] as Any, "built_in": ["drop ", "Copy", "Send", "Sized", "Sync", "Drop", "Fn", "FnMut", "FnOnce", "ToOwned", "Clone", "Debug", "PartialEq", "PartialOrd", "Eq", "Ord", "AsRef", "AsMut", "Into", "From", "Default", "Iterator", "Extend", "IntoIterator", "DoubleEndedIterator", "ExactSizeIterator", "SliceConcatExt", "ToString", "assert!", "assert_eq!", "bitflags!", "bytes!", "cfg!", "col!", "concat!", "concat_idents!", "debug_assert!", "debug_assert_eq!", "env!", "eprintln!", "panic!", "file!", "format!", "format_args!", "include_bytes!", "include_str!", "line!", "local_data_key!", "module_path!", "option_env!", "print!", "println!", "select!", "stringify!", "try!", "unimplemented!", "unreachable!", "vec!", "write!", "writeln!", "macro_rules!", "assert_ne!", "debug_assert_ne!"] as Any])
    lang.illegal = .regex("</")
    lang.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*")
            mode.end = .regex("\\*/")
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
        }()),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("'[a-zA-Z_][a-zA-Z0-9_]*(?!')")
            return mode
        }()),
        .mode(mode3),
        .mode(mode4),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("\\b0b([01_]+)([ui](8|16|32|64|128|size)|f(16|32|64|128))?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\b0o([0-7_]+)([ui](8|16|32|64|128|size)|f(16|32|64|128))?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\b0x([A-Fa-f0-9_]+)([ui](8|16|32|64|128|size)|f(16|32|64|128))?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\b(\\d[\\d_]*(\\.[0-9_]+)?([eE][+-]?[0-9_]+)?)([ui](8|16|32|64|128|size)|f(16|32|64|128))?")
                    return mode
                }(),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("\\bsafe"), .regex("\\s+"), .regex("extern")])
            mode.scope = .multi([1: "keyword", 3: "keyword"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("fn"), .regex("\\s+"), .regex("(r#)?[a-zA-Z_]\\w*")])
            mode.scope = .multi([1: "keyword", 3: "title.function"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("#!?\\[")
            mode.end = .regex("\\]")
            mode.contains = [
                .mode(mode1),
                .mode(mode5),
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
                .mode({
                    let mode = Mode()
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.begin = .regex("\\[")
                            mode.end = .regex("\\]")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.begin = .regex("\\{")
                            mode.end = .regex("\\}")
                            return mode
                        }(),
                    ]
                    mode.contains = [
                        .selfReference,
                        .mode(mode1),
                        .mode(mode5),
                        .mode(mode2),
                        .mode(mode3),
                        .mode(mode4),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("let"), .regex("\\s+"), .regex("(?:mut\\s+)?"), .regex("(r#)?[a-zA-Z_]\\w*")])
            mode.scope = .multi([1: "keyword", 3: "keyword", 4: "variable"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("for"), .regex("\\s+"), .regex("(r#)?[a-zA-Z_]\\w*"), .regex("\\s+"), .regex("in")])
            mode.scope = .multi([1: "keyword", 3: "variable", 5: "keyword"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("type"), .regex("\\s+"), .regex("(r#)?[a-zA-Z_]\\w*")])
            mode.scope = .multi([1: "keyword", 3: "title.class"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("(?:trait|enum|struct|union|impl|for)"), .regex("\\s+"), .regex("(r#)?[a-zA-Z_]\\w*")])
            mode.scope = .multi([1: "keyword", 3: "title.class"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z]\\w*::")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "Self" as Any, "built_in": ["drop ", "Copy", "Send", "Sized", "Sync", "Drop", "Fn", "FnMut", "FnOnce", "ToOwned", "Clone", "Debug", "PartialEq", "PartialOrd", "Eq", "Ord", "AsRef", "AsMut", "Into", "From", "Default", "Iterator", "Extend", "IntoIterator", "DoubleEndedIterator", "ExactSizeIterator", "SliceConcatExt", "ToString", "assert!", "assert_eq!", "bitflags!", "bytes!", "cfg!", "col!", "concat!", "concat_idents!", "debug_assert!", "debug_assert_eq!", "env!", "eprintln!", "panic!", "file!", "format!", "format_args!", "include_bytes!", "include_str!", "line!", "local_data_key!", "module_path!", "option_env!", "print!", "println!", "select!", "stringify!", "try!", "unimplemented!", "unreachable!", "vec!", "write!", "writeln!", "macro_rules!", "assert_ne!", "debug_assert_ne!"] as Any, "type": ["i8", "i16", "i32", "i64", "i128", "isize", "u8", "u16", "u32", "u64", "u128", "usize", "f16", "f32", "f64", "f128", "str", "char", "bool", "Box", "Option", "Result", "String", "Vec"] as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("punctuation")
            mode.begin = .regex("->")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title.function.invoke")
            mode.relevance = 0
            mode.begin = .regex("\\b(?!(?:let|for|while|if|else|match)\\b)(r#)?[a-zA-Z]\\w*(?=\\s*\\()")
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

    mode2.scope = .single("string")
    mode2.begin = .regex("b?\"")
    mode2.end = .regex("\"")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode3.scope = .single("string")
    mode3.begin = .regex("b?r(#{0,255})\"(.|\\n)*?\"\\1(?!#)")

    mode4.scope = .single("string")
    mode4.begin = .regex("b?'")
    mode4.end = .regex("'")
    mode4.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("char.escape")
            mode.match = .regex("\\\\('|\"|\\\\|\\w|x\\w{2}|u\\w{4}|U\\w{8})")
            return mode
        }()),
    ]

    mode5.scope = .single("comment")
    mode5.begin = .regex("/\\*")
    mode5.end = .regex("\\*/")
    mode5.contains = [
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

    return lang
}

/// Register rust language
public extension HighlightJS {
    func registerRust() {
        registerLanguage("rust", definition: rustLanguage)
    }
}
