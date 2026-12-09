// Auto-generated from highlight.js
// Language: erlang

import Foundation

/// erlang language definition
public func erlangLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "after and andalso|10 band begin bnot bor bsl bzr bxor case catch cond div end fun if let not of orelse|10 query receive rem try when xor maybe else" as Any, "literal": "false true" as Any])

    lang.name = "Erlang"
    lang.aliases = ["erl"]
    lang.keywords = keywords1
    lang.illegal = .regex("(</|\\*=|\\+=|-=|/\\*|\\*/|\\(\\*|\\*\\))")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.begin = .regex("^[a-z'][a-zA-Z0-9_']*\\s*\\(")
            mode.end = .regex("->")
            mode.returnBegin = true
            mode.illegal = .regex("\\(|#|//|/\\*|\\\\|:|;")
            mode.contains = [
                .mode(mode1),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-z'][a-zA-Z0-9_']*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            mode.starts = {
                let mode = Mode()
                mode.end = .regex(";|\\.")
                mode.keywords = keywords1
                mode.contains = [
                    .mode(mode2),
                    .mode(mode3),
                    .mode(mode4),
                    .mode(mode6),
                    .mode(mode7),
                    .mode(mode8),
                    .mode(mode9),
                    .mode(mode10),
                    .mode(mode11),
                    .mode(mode12),
                    .mode(mode13),
                    .mode(mode14),
                    .mode(mode15),
                ]
                return mode
            }()
            return mode
        }()),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^-")
            mode.end = .regex("\\.")
            mode.relevance = 0
            mode.excludeEnd = true
            mode.returnBegin = true
            mode.keywords = .grouped(["$pattern": "-[a-zA-Z]\\w*" as Any, "keyword": "-module|1.5 -record|1.5 -undef|1.5 -export|1.5 -ifdef|1.5 -ifndef|1.5 -author|1.5 -copyright|1.5 -doc|1.5 -moduledoc|1.5 -vsn|1.5 -import|1.5 -include|1.5 -include_lib|1.5 -compile|1.5 -define|1.5 -else|1.5 -endif|1.5 -file|1.5 -behaviour|1.5 -behavior|1.5 -spec|1.5 -on_load|1.5 -nifs|1.5" as Any])
            mode.contains = [
                .mode(mode1),
                .mode(mode7),
                .mode(mode8),
                .mode(mode9),
            ]
            return mode
        }()),
        .mode(mode10),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode14),
        .mode(mode12),
        .mode(mode13),
        .mode(mode11),
        .mode(mode15),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\.$")
            return mode
        }()),
    ]

    mode1.scope = .single("params")
    mode1.begin = .regex("\\(")
    mode1.end = .regex("\\)")
    mode1.contains = [
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
    ]

    mode2.scope = .single("comment")
    mode2.begin = .regex("%")
    mode2.end = .regex("$")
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

    mode3.begin = .regex("fun\\s+[a-z'][a-zA-Z0-9_']*/\\d+")

    mode4.beginKeywords = "fun receive if try case maybe"
    mode4.end = .regex("end")
    mode4.keywords = keywords1
    mode4.contains = [
        .mode(mode2),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode5),
            ]
            mode.scope = .single("")
            return mode
        }()),
        .selfReference,
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
    ]

    mode5.begin = .regex("\\\\[\\s\\S]")
    mode5.relevance = 0

    mode6.begin = .regex("([a-z'][a-zA-Z0-9_']*:[a-z'][a-zA-Z0-9_']*|[a-z'][a-zA-Z0-9_']*)\\(")
    mode6.end = .regex("\\)")
    mode6.returnBegin = true
    mode6.relevance = 0
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("([a-z'][a-zA-Z0-9_']*:[a-z'][a-zA-Z0-9_']*|[a-z'][a-zA-Z0-9_']*)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.endsWithParent = true
            mode.returnEnd = true
            mode.relevance = 0
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
                .mode(mode6),
                .mode(mode7),
                .mode(mode8),
                .mode(mode9),
                .mode(mode10),
                .mode(mode11),
                .mode(mode12),
                .mode(mode13),
                .mode(mode14),
                .mode(mode15),
            ]
            return mode
        }()),
    ]

    mode7.scope = .single("string")
    mode7.contains = [
        .mode(mode5),
    ]
    mode7.variants = [
        {
            let mode = Mode()
            mode.match = .regex("~\\w?\"\"\"(\"*)(?!\")[\\s\\S]*?\"\"\"\\1")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?\\(")
            mode.end = .regex("\\)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?\\[")
            mode.end = .regex("\\]")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?\\{")
            mode.end = .regex("\\}")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?<")
            mode.end = .regex(">")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?\\/")
            mode.end = .regex("\\/")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?\\|")
            mode.end = .regex("\\|")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?'")
            mode.end = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?\"")
            mode.end = .regex("\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?`")
            mode.end = .regex("`")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\w?#")
            mode.end = .regex("#")
            return mode
        }(),
    ]

    mode8.scope = .single("string")
    mode8.match = .regex("\"\"\"(\"*)(?!\")[\\s\\S]*?\"\"\"\\1")

    mode9.scope = .single("string")
    mode9.begin = .regex("\"")
    mode9.end = .regex("\"")
    mode9.illegal = .regex("\\n")
    mode9.contains = [
        .mode(mode5),
    ]

    mode10.scope = .single("number")
    mode10.begin = .regex("\\b(\\d+(_\\d+)*#[a-fA-F0-9]+(_[a-fA-F0-9]+)*|\\d+(_\\d+)*(\\.\\d+(_\\d+)*)?([eE][-+]?\\d+)?)")
    mode10.relevance = 0

    mode11.begin = .regex("\\{")
    mode11.end = .regex("\\}")
    mode11.relevance = 0
    mode11.contains = [
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .selfReference,
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
    ]

    mode12.begin = .regex("\\b_([A-Z][A-Za-z0-9_]*)?")
    mode12.relevance = 0

    mode13.begin = .regex("[A-Z][a-zA-Z0-9_]*")
    mode13.relevance = 0

    mode14.begin = .regex("#[a-zA-Z_]\\w*")
    mode14.relevance = 0
    mode14.returnBegin = true
    mode14.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("#[a-zA-Z_]\\w*")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\{")
            mode.end = .regex("\\}")
            mode.relevance = 0
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
                .mode(mode6),
                .mode(mode7),
                .mode(mode8),
                .mode(mode9),
                .mode(mode10),
                .mode(mode11),
                .mode(mode12),
                .mode(mode13),
                .mode(mode14),
                .mode(mode15),
            ]
            return mode
        }()),
    ]

    mode15.scope = .single("string")
    mode15.match = .regex("\\$(\\\\([^0-9]|[0-9]{1,3}|)|.)")

    return lang
}

/// Register erlang language
public extension HighlightJS {
    func registerErlang() {
        registerLanguage("erlang", definition: erlangLanguage)
    }
}
