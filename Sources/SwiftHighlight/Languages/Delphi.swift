// Auto-generated from highlight.js
// Language: delphi

import Foundation

/// delphi language definition
public func delphiLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["exports", "register", "file", "shl", "array", "record", "property", "for", "mod", "while", "set", "ally", "label", "uses", "raise", "not", "stored", "class", "safecall", "var", "interface", "or", "private", "static", "exit", "index", "inherited", "to", "else", "stdcall", "override", "shr", "asm", "far", "resourcestring", "finalization", "packed", "virtual", "out", "and", "protected", "library", "do", "xorwrite", "goto", "near", "function", "end", "div", "overload", "object", "unit", "begin", "string", "on", "inline", "repeat", "until", "destructor", "write", "message", "program", "with", "read", "initialization", "except", "default", "nil", "if", "case", "cdecl", "in", "downto", "threadvar", "of", "try", "pascal", "const", "external", "constructor", "type", "public", "then", "implementation", "finally", "published", "procedure", "absolute", "reintroduce", "operator", "as", "is", "abstract", "alias", "assembler", "bitpacked", "break", "continue", "cppdecl", "cvar", "enumerator", "experimental", "platform", "deprecated", "unimplemented", "dynamic", "export", "far16", "forward", "generic", "helper", "implements", "interrupt", "iochecks", "local", "name", "nodefault", "noreturn", "nostackframe", "oldfpccall", "otherwise", "saveregisters", "softfloat", "specialize", "strict", "unaligned", "varargs"] as Any])

    lang.name = "Delphi"
    lang.aliases = ["dpr", "dfm", "pas", "pascal"]
    lang.caseInsensitive = true
    lang.keywords = keywords1
    lang.illegal = .regex("\"|\\$[G-Zg-z]|\\/\\*|<\\/|\\|")
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.relevance = 0
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\b\\d[\\d_]*(\\.\\d[\\d_]*)?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\$[\\dA-Fa-f_]+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\$")
                    mode.relevance = 0
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("&[0-7][0-7_]*")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("%[01_]+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("%")
                    mode.relevance = 0
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z]\\w*\\s*=\\s*class\\s*\\(")
            mode.returnBegin = true
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.beginKeywords = "function constructor destructor procedure"
            mode.end = .regex("[\\:;]")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "function constructor|10 destructor|10 procedure|10" as Any])
            mode.contains = [
                .mode(mode3),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode2),
                        .mode(mode4),
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                    ]
                    return mode
                }()),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
            ]
            return mode
        }()),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
    ]

    mode1.scope = .single("string")
    mode1.begin = .regex("'")
    mode1.end = .regex("'")
    mode1.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("''")
            return mode
        }()),
    ]

    mode2.scope = .single("string")
    mode2.variants = [
        {
            let mode = Mode()
            mode.match = .regex("#\\d[\\d_]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("#\\$[\\dA-Fa-f][\\dA-Fa-f_]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("#&[0-7][0-7_]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("#%[01][01_]*")
            return mode
        }(),
    ]

    mode3.scope = .single("title")
    mode3.begin = .regex("[a-zA-Z]\\w*")
    mode3.relevance = 0

    mode4.scope = .single("meta")
    mode4.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\{\\$")
            mode.end = .regex("\\}")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\(\\*\\$")
            mode.end = .regex("\\*\\)")
            return mode
        }(),
    ]

    mode5.scope = .single("comment")
    mode5.begin = .regex("//")
    mode5.end = .regex("$")
    mode5.contains = [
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

    mode6.scope = .single("comment")
    mode6.begin = .regex("\\{")
    mode6.end = .regex("\\}")
    mode6.contains = [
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
    mode6.relevance = 0

    mode7.scope = .single("comment")
    mode7.begin = .regex("\\(\\*")
    mode7.end = .regex("\\*\\)")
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
    mode7.relevance = 10

    return lang
}

/// Register delphi language
public extension HighlightJS {
    func registerDelphi() {
        registerLanguage("delphi", definition: delphiLanguage)
    }
}
