// Auto-generated from highlight.js
// Language: kotlin

import Foundation

/// kotlin language definition
public func kotlinLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "abstract as val var vararg get set class object open private protected public noinline crossinline dynamic final enum if else do while for when throw try catch finally import package is in fun override companion reified inline lateinit init interface annotation data sealed internal infix operator out by constructor super tailrec where const inner suspend typealias external expect actual" as Any, "built_in": "Byte Short Char Int Long Boolean Float Double Void Unit Nothing" as Any, "literal": "true false null" as Any])

    lang.name = "Kotlin"
    lang.aliases = ["kt", "kts", "ktm", "ktx"]
    lang.keywords = keywords1
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*\\*")
            mode.end = .regex("\\*/")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("doctag")
                    mode.begin = .regex("@[A-Za-z]+")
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
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.begin = .regex("\\b(break|continue|return|this)\\b")
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.scope = .single("symbol")
                        mode.begin = .regex("@\\w+")
                        return mode
                    }()),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("[a-zA-Z_]\\w*@")
            return mode
        }()),
        .mode(mode3),
        .mode(mode4),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.beginKeywords = "fun"
            mode.end = .regex("[(]|$")
            mode.returnBegin = true
            mode.excludeEnd = true
            mode.keywords = keywords1
            mode.relevance = 5
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[a-zA-Z_]\\w*\\s*\\(")
                    mode.returnBegin = true
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode13),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("type")
                    mode.begin = .regex("<")
                    mode.end = .regex(">")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "reified" as Any])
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
                    mode.relevance = 0
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex(":")
                            mode.end = .regex("[=,\\/]")
                            mode.endsWithParent = true
                            mode.contains = [
                                .mode(mode14),
                                .mode(mode1),
                                .mode(mode2),
                            ]
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode1),
                        .mode(mode2),
                        .mode(mode3),
                        .mode(mode4),
                        .mode(mode9),
                        .mode(mode8),
                    ]
                    return mode
                }()),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("class|interface|trait"), .regex("\\s+"), .regex("[a-zA-Z_]\\w*")])
            mode.beginScope = .multi([3: "title.class"])
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "class interface trait" as Any])
            mode.end = .regex("[\\:\\{(]|$")
            mode.excludeEnd = true
            mode.illegal = .regex("extends implements")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "public protected internal private constructor"
                    return mode
                }()),
                .mode(mode13),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("type")
                    mode.begin = .regex("<")
                    mode.end = .regex(">")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("type")
                    mode.begin = .regex("[,:]\\s*")
                    mode.end = .regex("[<\\(,){\\s]|$")
                    mode.excludeBegin = true
                    mode.returnEnd = true
                    return mode
                }()),
                .mode(mode3),
                .mode(mode4),
            ]
            return mode
        }()),
        .mode(mode9),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#!/usr/bin/env")
            mode.end = .regex("$")
            mode.illegal = .regex("\n")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("(\\b([0-9](_*[0-9])*)((\\.([0-9](_*[0-9])*))|\\.)?|(\\.([0-9](_*[0-9])*)))[eE][+-]?([0-9](_*[0-9])*)[fF]?\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b([0-9](_*[0-9])*)((\\.([0-9](_*[0-9])*))[fF]?\\b|\\.([fF]\\b)?)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("(\\.([0-9](_*[0-9])*))[fF]?\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b([0-9](_*[0-9])*)[fF]\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b(0|[1-9](_*[0-9])*)[uU]?L?\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b0[xX]([0-9a-fA-F](_*[0-9a-fA-F])*)[uU]?L?\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b0[bB][01](_*[01])*[uU]?L?\\b")
                    return mode
                }(),
            ]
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

    mode2.scope = .single("comment")
    mode2.begin = .regex("/\\*")
    mode2.end = .regex("\\*/")
    mode2.contains = [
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

    mode3.scope = .single("meta")
    mode3.begin = .regex("@(?:file|property|field|get|set|receiver|param|setparam|delegate)\\s*:(?:\\s*[a-zA-Z_]\\w*)?")

    mode4.scope = .single("meta")
    mode4.begin = .regex("@[a-zA-Z_]\\w*")
    mode4.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.variants = [
                        mode5,
                        mode10,
                        mode12,
                    ]
                    return mode
                }()),
                .selfReference,
            ]
            return mode
        }()),
    ]

    mode5.begin = .regex("\"\"\"")
    mode5.end = .regex("\"\"\"(?=[^\"])")
    mode5.contains = [
        .mode(mode6),
        .mode(mode7),
    ]

    mode6.scope = .single("variable")
    mode6.begin = .regex("\\$[a-zA-Z_]\\w*")

    mode7.scope = .single("subst")
    mode7.begin = .regex("\\$\\{")
    mode7.end = .regex("\\}")
    mode7.contains = [
        .mode(mode8),
        .mode(mode9),
    ]

    mode8.scope = .single("number")
    mode8.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode8.relevance = 0

    mode9.scope = .single("string")
    mode9.variants = [
        mode5,
        mode10,
        mode12,
    ]

    mode10.begin = .regex("'")
    mode10.end = .regex("'")
    mode10.illegal = .regex("\\n")
    mode10.contains = [
        .mode(mode11),
    ]

    mode11.begin = .regex("\\\\[\\s\\S]")
    mode11.relevance = 0

    mode12.begin = .regex("\"")
    mode12.end = .regex("\"")
    mode12.illegal = .regex("\\n")
    mode12.contains = [
        .mode(mode11),
        .mode(mode6),
        .mode(mode7),
    ]

    mode13.scope = .single("title")
    mode13.begin = .regex("[a-zA-Z_]\\w*")
    mode13.relevance = 0

    mode14.variants = [
        {
            let mode = Mode()
            mode.scope = .single("type")
            mode.begin = .regex("[a-zA-Z_]\\w*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode(mode14),
            ]
            return mode
        }(),
    ]

    return lang
}

/// Register kotlin language
public extension HighlightJS {
    func registerKotlin() {
        registerLanguage("kotlin", definition: kotlinLanguage)
    }
}
