// Auto-generated from highlight.js
// Language: odin

import Foundation

/// odin language definition
public func odinLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "Odin"
    lang.aliases = ["odinlang"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["asm", "auto_cast", "break", "case", "cast", "context", "continue", "defer", "distinct", "do", "dynamic", "else", "enum", "fallthrough", "for", "foreign", "if", "import", "in", "map", "not_in", "or_else", "or_return", "package", "proc", "return", "struct", "switch", "transmute", "type", "union", "using", "when", "where"] as Any, "type": ["Maybe", "Objc_Block", "any", "b16", "b32", "b64", "b8", "bool", "byte", "complex128", "complex32", "complex64", "cstring", "f16", "f16be", "f16le", "f32", "f32be", "f32le", "f64", "f64be", "f64le", "i128", "i128be", "i128le", "i16", "i16be", "i16le", "i32", "i32be", "i32le", "i64", "i64be", "i64le", "i8", "int", "matrix", "quaternion128", "quaternion256", "quaternion64", "rawptr", "rune", "string", "typeid", "u128", "u128be", "u128le", "u16", "u16be", "u16le", "u32", "u32be", "u32le", "u64", "u64be", "u64le", "u8", "uint", "uintptr"] as Any, "literal": ["true", "false", "nil"] as Any, "built_in": ["abs", "align_of", "append", "append_elem", "append_elems", "append_string", "assert", "assign_at", "assign_at_elems", "cap", "clamp", "complex", "conj", "copy", "copy_from_string", "copy_slice", "delete", "delete_dynamic_array", "delete_map", "delete_slice", "ensure", "imag", "inject_at", "inject_at_elems", "len", "make", "make_dynamic_array", "make_map", "make_slice", "map_entry", "map_insert", "map_upsert", "max", "min", "new", "new_clone", "offset_of", "offset_of_by_string", "offset_of_member", "offset_of_selector", "ordered_remove", "panic", "pop", "pop_front", "pop_front_safe", "pop_safe", "quaternion", "raw_data", "raw_soa_footer_dynamic_array", "raw_soa_footer_slice", "real", "remove_range", "reserve", "reserve_map", "resize_dynamic_array", "shrink_map", "size_of", "soa_unzip", "soa_zip", "swizzle", "type_info_of", "type_of", "typeid_of", "unimplemented", "unordered_remove"] as Any])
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
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\\\[\\s\\S]")
                            mode.relevance = 0
                            return mode
                        }()),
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
            mode.scope = .single("string")
            mode.match = .regex("'(?!\\\\?[\\x{10000}-\\x{10FFFF}])(?:\\\\(?:.|[0Uux][0-9A-Fa-f]{1,6})|[^\\n\\r'\\\\])'")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\b0b[01_]+\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b0o[0-7_]+\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b0x[\\dA-F_a-f]+\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b\\d+(?:\\.\\d*)?(?:[eE][+-]?\\d+)?[ijk]?\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("-\\.\\d(_?\\d)*([eE][+-]?\\d+)?i?")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\b[A-Za-z_]\\w*"), .regex("\\s*::\\s*"), .regex("\\bproc\\b")])
            mode.scope = .multi([1: "title.function", 3: "keyword"])
            return mode
        }()),
    ]

    return lang
}

/// Register odin language
public extension HighlightJS {
    func registerOdin() {
        registerLanguage("odin", definition: odinLanguage)
    }
}
