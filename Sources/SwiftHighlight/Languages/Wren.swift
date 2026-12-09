// Auto-generated from highlight.js
// Language: wren

import Foundation

/// wren language definition
public func wrenLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()

    lang.name = "Wren"
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["as", "break", "class", "construct", "continue", "else", "for", "foreign", "if", "import", "in", "is", "return", "static", "var", "while"] as Any, "variable.language": ["this", "super"] as Any, "literal": ["true", "false", "null"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .array([.regex("#!?"), .regex("[A-Za-z_]+(?=\\()")])
                    mode.beginScope = .multi([:])
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "literal": ["true", "false", "null"] as Any])
                    mode.contains = []
                    mode.end = .regex("\\)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .array([.regex("#!?"), .regex("[A-Za-z_]+")])
                    mode.beginScope = .multi([:])
                    mode.end = .regex("$")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\/\\*\\*")
            mode.end = .regex("\\*\\/")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.match = .regex("@[a-z]+")
                    mode.scope = .single("doctag")
                    return mode
                }()),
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
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .array([.regex("class\\s+"), .regex("[a-zA-Z]\\w*"), .regex("\\s+is\\s+"), .regex("[a-zA-Z]\\w*")])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("class\\s+"), .regex("[a-zA-Z]\\w*")])
                    return mode
                }(),
            ]
            mode.scope = .multi([2: "title.class", 4: "title.class.inherited"])
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["as", "break", "class", "construct", "continue", "else", "for", "foreign", "if", "import", "in", "is", "return", "static", "var", "while"] as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("[a-zA-Z]\\w*"), .regex("\\s*"), .regex("="), .regex("\\s*"), .regex("\\("), .regex("[a-zA-Z]\\w*"), .regex("\\)\\s*\\{")])
            mode.scope = .multi([1: "title.function", 3: "operator", 6: "params"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("(?:\\b(?!(if|while|for|else|super)\\b)[a-zA-Z]\\w*|(?:-|~|\\*|%|\\.\\.\\.|\\.\\.|\\+|<<|>>|>=|<=|<|>|\\^|!=|!|\\bis\\b|==|&&|&|\\|\\||\\||\\?:|=))(?=\\s*\\([^)]+\\)\\s*\\{)")
            mode.scope = .single("title.function")
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.begin = .regex("\\(")
                        mode.end = .regex("\\)")
                        mode.contains = [
                            .mode({
                                let mode = Mode()
                                mode.relevance = 0
                                mode.scope = .single("params")
                                mode.match = .regex("[a-zA-Z]\\w*")
                                return mode
                            }()),
                        ]
                        return mode
                    }()),
                ]
                return mode
            }()
            return mode
        }()),
        .mode(mode4),
        .mode(mode6),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.scope = .single("property")
            mode.begin = .regex("\\.(?=[a-zA-Z]\\w*)")
            mode.end = .regex("[a-zA-Z]\\w*")
            mode.excludeBegin = true
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.relevance = 0
            mode.match = .regex("\\b(?!as|break|class|construct|continue|else|for|foreign|if|import|in|is|return|static|var|while|this|super|true|false|null\\b)[a-zA-Z_]\\w*(?:[?!]|\\b)")
            mode.scope = .single("variable")
            return mode
        }()),
    ]

    mode1.scope = .single("number")
    mode1.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode1.relevance = 0

    mode2.scope = .single("string")
    mode2.begin = .regex("\"")
    mode2.end = .regex("\"")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("subst")
            mode.begin = .regex("%\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode(mode1),
                .mode(mode3),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("char.escape")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\\\\\\\|\\\\[\"0%abefnrtv]")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\\\x[0-9A-F]{2}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\\\u[0-9A-F]{4}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\\\U[0-9A-F]{8}")
                    return mode
                }(),
            ]
            return mode
        }()),
    ]

    mode3.relevance = 0
    mode3.match = .regex("\\b[A-Z]+[a-z]+([A-Z]+[a-z]+)*")
    mode3.scope = .single("title.class")
    mode3.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "_": ["Bool", "Class", "Fiber", "Fn", "List", "Map", "Null", "Num", "Object", "Range", "Sequence", "String", "System"] as Any])

    mode4.relevance = 0
    mode4.match = .regex("\\b(?!(if|while|for|else|super)\\b)[a-zA-Z]\\w*(?=\\s*[({])")
    mode4.scope = .single("title.function")

    mode5.relevance = 0
    mode5.match = .regex("\\b_[a-zA-Z]\\w*")
    mode5.scope = .single("variable")

    mode6.relevance = 0
    mode6.match = .regex("(?:-|~|\\*|%|\\.\\.\\.|\\.\\.|\\+|<<|>>|>=|<=|<|>|\\^|!=|!|\\bis\\b|==|&&|&|\\|\\||\\||\\?:|=)")
    mode6.scope = .single("operator")

    return lang
}

/// Register wren language
public extension HighlightJS {
    func registerWren() {
        registerLanguage("wren", definition: wrenLanguage)
    }
}
