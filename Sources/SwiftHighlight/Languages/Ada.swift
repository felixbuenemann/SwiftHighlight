// Auto-generated from highlight.js
// Language: ada

import Foundation

/// ada language definition
public func adaLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()

    lang.name = "Ada"
    lang.caseInsensitive = true
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["abort", "else", "new", "return", "abs", "elsif", "not", "reverse", "abstract", "end", "accept", "entry", "select", "access", "exception", "of", "separate", "aliased", "exit", "or", "some", "all", "others", "subtype", "and", "for", "out", "synchronized", "array", "function", "overriding", "at", "tagged", "generic", "package", "task", "begin", "goto", "pragma", "terminate", "body", "private", "then", "if", "procedure", "type", "case", "in", "protected", "constant", "interface", "is", "raise", "use", "declare", "range", "delay", "limited", "record", "when", "delta", "loop", "rem", "while", "digits", "renames", "with", "do", "mod", "requeue", "xor", "parallel"] as Any, "literal": ["True", "False"] as Any])
    lang.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\"\"")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'.'")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\b(\\d(_|\\d)*#\\w+(\\.\\w+)?#([eE][-+]?\\d(_|\\d)*)?|\\d(_|\\d)*(\\.\\d(_|\\d)*)?([eE][-+]?\\d(_|\\d)*)?)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("'[A-Za-z](_?[A-Za-z0-9.])*")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("(\\bwith\\s+)?(\\bprivate\\s+)?\\bpackage\\s+(\\bbody\\s+)?")
            mode.end = .regex("(is|$)")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "package body" as Any])
            mode.excludeBegin = true
            mode.excludeEnd = true
            mode.illegal = .regex("\\{\\}%#'\"")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(\\b(with|overriding)\\s+)?\\b(function|procedure)\\s+")
            mode.end = .regex("(\\bis|\\bwith|\\brenames|\\)\\s*;)")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "overriding function procedure with is renames return" as Any])
            mode.returnBegin = true
            mode.contains = [
                .mode(mode1),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("(\\bwith\\s+)?\\b(function|procedure)\\s+")
                    mode.end = .regex("(\\(|\\s+|$)")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.illegal = .regex("\\{\\}%#'\"")
                    return mode
                }()),
                .mode(mode2),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("type")
                    mode.begin = .regex("\\breturn\\s+")
                    mode.end = .regex("(\\s+|;|$)")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "return" as Any])
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.endsParent = true
                    mode.illegal = .regex("\\{\\}%#'\"")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("type")
            mode.begin = .regex("\\b(sub)?type\\s+")
            mode.end = .regex("\\s+")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "type" as Any])
            mode.excludeBegin = true
            mode.illegal = .regex("\\{\\}%#'\"")
            return mode
        }()),
        .mode(mode2),
    ]

    mode1.scope = .single("comment")
    mode1.begin = .regex("--")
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

    mode2.begin = .regex("\\s+:\\s+")
    mode2.end = .regex("\\s*(:=|;|\\)|=>|$)")
    mode2.illegal = .regex("\\{\\}%#'\"")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.beginKeywords = "loop for declare others"
            mode.endsParent = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.beginKeywords = "not null constant access function procedure in out aliased exception"
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("type")
            mode.begin = .regex("[A-Za-z](_?[A-Za-z0-9.])*")
            mode.endsParent = true
            mode.relevance = 0
            return mode
        }()),
    ]

    return lang
}

/// Register ada language
public extension HighlightJS {
    func registerAda() {
        registerLanguage("ada", definition: adaLanguage)
    }
}
