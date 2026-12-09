// Auto-generated from highlight.js
// Language: elixir

import Foundation

/// elixir language definition
public func elixirLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[a-zA-Z_][a-zA-Z0-9_.]*(!|\\?)?" as Any, "keyword": ["after", "alias", "and", "case", "catch", "cond", "defstruct", "defguard", "defguardp", "do", "else", "end", "fn", "for", "if", "import", "in", "not", "or", "quote", "raise", "receive", "require", "reraise", "rescue", "try", "unless", "unquote", "unquote_splicing", "use", "when", "with|0"] as Any, "literal": ["false", "nil", "true"] as Any])

    lang.name = "Elixir"
    lang.aliases = ["ex", "exs"]
    lang.keywords = keywords1
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
    ]

    mode1.scope = .single("string")
    mode1.match = .regex("\\?'")
    mode1.relevance = 0

    mode2.scope = .single("string")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
        .mode(mode3),
    ]
    mode2.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'''")
            mode.end = .regex("'''")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~S\"\"\"")
            mode.end = .regex("\"\"\"")
            mode.contains = []
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~S\"")
            mode.end = .regex("\"")
            mode.contains = []
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~S'''")
            mode.end = .regex("'''")
            mode.contains = []
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~S'")
            mode.end = .regex("'")
            mode.contains = []
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }(),
    ]

    mode3.scope = .single("subst")
    mode3.begin = .regex("#\\{")
    mode3.end = .regex("\\}")
    mode3.keywords = keywords1
    mode3.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
    ]

    mode4.scope = .single("regex")
    mode4.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("~r(?=[/|(\\[{<\"'])")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\"")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("'")
                    mode.end = .regex("'[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\'")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\/")
                    mode.end = .regex("\\/[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\/")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\|")
                    mode.end = .regex("\\|[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\|")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\)")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\[")
                    mode.end = .regex("\\][uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\]")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\{")
                    mode.end = .regex("\\}[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\}")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("<")
                    mode.end = .regex(">[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\>")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode3),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~R(?=[/|(\\[{<\"'])")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\"")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("'")
                    mode.end = .regex("'[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\'")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\/")
                    mode.end = .regex("\\/[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\/")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\|")
                    mode.end = .regex("\\|[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\|")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\)")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\[")
                    mode.end = .regex("\\][uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\]")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\{")
                    mode.end = .regex("\\}[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\\\}")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("<")
                    mode.end = .regex(">[uismxfU]{0,7}")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("char.escape")
                            mode.begin = .regex("\\\\>")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
    ]

    mode5.match = .regex("\\\\[\\s\\S]")
    mode5.scope = .single("char.escape")
    mode5.relevance = 0

    mode6.scope = .single("string")
    mode6.begin = .regex("~[A-Z](?=[/|(\\[{<\"'])")
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\"")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\'")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\/")
            mode.end = .regex("\\/")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\/")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\|")
            mode.end = .regex("\\|")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\|")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\)")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\[")
            mode.end = .regex("\\]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\]")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\{")
            mode.end = .regex("\\}")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\}")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("<")
            mode.end = .regex(">")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\>")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    mode7.scope = .single("string")
    mode7.begin = .regex("~[a-z](?=[/|(\\[{<\"'])")
    mode7.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\"")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\'")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\/")
            mode.end = .regex("\\/")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\/")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\|")
            mode.end = .regex("\\|")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\|")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\)")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\[")
            mode.end = .regex("\\]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\]")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\{")
            mode.end = .regex("\\}")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\\\}")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("<")
            mode.end = .regex(">")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.begin = .regex("\\\\>")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
                .mode(mode3),
            ]
            return mode
        }()),
    ]

    mode8.scope = .single("comment")
    mode8.begin = .regex("#")
    mode8.end = .regex("$")
    mode8.contains = [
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

    mode9.scope = .single("class")
    mode9.beginKeywords = "defimpl defmodule defprotocol defrecord"
    mode9.end = .regex("\\bdo\\b|$|;")
    mode9.contains = [
        .mode(mode10),
    ]

    mode10.scope = .single("title")
    mode10.begin = .regex("[a-zA-Z_][a-zA-Z0-9_.]*(!|\\?)?")
    mode10.relevance = 0
    mode10.endsParent = true

    mode11.scope = .single("function")
    mode11.beginKeywords = "def defp defmacro defmacrop"
    mode11.end = .regex("\\B\\b")
    mode11.contains = [
        .mode(mode10),
    ]

    mode12.begin = .regex("::")

    mode13.scope = .single("symbol")
    mode13.begin = .regex(":(?![\\s:])")
    mode13.contains = [
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z_]\\w*[!?=]?|[-+~]@|<<|>>|=~|===?|<=>|[<>]=?|\\*\\*|[-/+%^&*~`|]|\\[\\]=?")
            return mode
        }()),
    ]
    mode13.relevance = 0

    mode14.scope = .single("symbol")
    mode14.begin = .regex("[a-zA-Z_][a-zA-Z0-9_.]*(!|\\?)?:(?!:)")
    mode14.relevance = 0

    mode15.scope = .single("title.class")
    mode15.begin = .regex("(\\b[A-Z][a-zA-Z0-9_]+)")
    mode15.relevance = 0

    mode16.scope = .single("number")
    mode16.begin = .regex("(\\b0o[0-7_]+)|(\\b0b[01_]+)|(\\b0x[0-9a-fA-F_]+)|(-?\\b[0-9][0-9_]*(\\.[0-9_]+([eE][-+]?[0-9]+)?)?)")
    mode16.relevance = 0

    mode17.scope = .single("variable")
    mode17.begin = .regex("(\\$\\W)|((\\$|@@?)(\\w+))")

    return lang
}

/// Register elixir language
public extension HighlightJS {
    func registerElixir() {
        registerLanguage("elixir", definition: elixirLanguage)
    }
}
