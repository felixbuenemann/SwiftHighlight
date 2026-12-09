// Auto-generated from highlight.js
// Language: lisp

import Foundation

/// lisp language definition
public func lispLanguage(_ hljs: HighlightJS) -> Language {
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

    lang.name = "Lisp"
    lang.illegal = .regex("\\S")
    lang.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#![ ]*\\/")
            mode.end = .regex("$")
            mode.relevance = 0
            mode.onBegin = GrammarCallbacks.shebang
            return mode
        }()),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode9),
        .mode(mode10),
        .mode(mode8),
    ]

    mode1.scope = .single("number")
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("(-|\\+)?\\d+(\\.\\d+|\\/\\d+)?((d|e|f|l|s|D|E|F|L|S)(\\+|-)?\\d+)?")
            mode.relevance = 0
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#(b|B)[0-1]+(/[0-1]+)?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#(o|O)[0-7]+(/[0-7]+)?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#(x|X)[0-9a-fA-F]+(/[0-9a-fA-F]+)?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#(c|C)\\((-|\\+)?\\d+(\\.\\d+|\\/\\d+)?((d|e|f|l|s|D|E|F|L|S)(\\+|-)?\\d+)? +(-|\\+)?\\d+(\\.\\d+|\\/\\d+)?((d|e|f|l|s|D|E|F|L|S)(\\+|-)?\\d+)?")
            mode.end = .regex("\\)")
            return mode
        }(),
    ]

    mode2.scope = .single("literal")
    mode2.begin = .regex("\\b(t{1}|nil)\\b")

    mode3.scope = .single("string")
    mode3.begin = .regex("\"")
    mode3.end = .regex("\"")
    mode3.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode4.scope = .single("comment")
    mode4.begin = .regex(";")
    mode4.end = .regex("$")
    mode4.contains = [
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
    mode4.relevance = 0

    mode5.contains = [
        .mode(mode1),
        .mode(mode3),
        .mode(mode6),
        .mode(mode7),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .selfReference,
                .mode(mode2),
                .mode(mode3),
                .mode(mode1),
                .mode(mode8),
            ]
            return mode
        }()),
        .mode(mode8),
    ]
    mode5.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("['`]\\(")
            mode.end = .regex("\\)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\(quote ")
            mode.end = .regex("\\)")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "name": "quote" as Any])
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'\\|[\\s\\S]*?\\|")
            return mode
        }(),
    ]

    mode6.scope = .single("variable")
    mode6.match = .regex("\\*[^\\s()*]+\\*")

    mode7.scope = .single("symbol")
    mode7.begin = .regex("[\\:&][a-zA-Z_\\-+\\*\\/<=>&#][a-zA-Z0-9_\\-+*\\/<=>&#!]*")

    mode8.begin = .regex("[a-zA-Z_\\-+\\*\\/<=>&#][a-zA-Z0-9_\\-+*\\/<=>&#!]*")
    mode8.relevance = 0

    mode9.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'[a-zA-Z_\\-+\\*\\/<=>&#][a-zA-Z0-9_\\-+*\\/<=>&#!]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#'[a-zA-Z_\\-+\\*\\/<=>&#][a-zA-Z0-9_\\-+*\\/<=>&#!]*(::[a-zA-Z_\\-+\\*\\/<=>&#][a-zA-Z0-9_\\-+*\\/<=>&#!]*)*")
            return mode
        }(),
    ]

    mode10.begin = .regex("\\(\\s*")
    mode10.end = .regex("\\)")
    mode10.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("name")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("[a-zA-Z_\\-+\\*\\/<=>&#][a-zA-Z0-9_\\-+*\\/<=>&#!]*")
                    mode.relevance = 0
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\|[\\s\\S]*?\\|")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.endsWithParent = true
            mode.relevance = 0
            mode.contains = [
                .mode(mode5),
                .mode(mode9),
                .mode(mode10),
                .mode(mode2),
                .mode(mode1),
                .mode(mode3),
                .mode(mode4),
                .mode(mode6),
                .mode(mode7),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\|[\\s\\S]*?\\|")
                    return mode
                }()),
                .mode(mode8),
            ]
            return mode
        }()),
    ]

    return lang
}

/// Register lisp language
public extension HighlightJS {
    func registerLisp() {
        registerLanguage("lisp", definition: lispLanguage)
    }
}
