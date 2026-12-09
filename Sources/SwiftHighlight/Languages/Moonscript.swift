// Auto-generated from highlight.js
// Language: moonscript

import Foundation

/// moonscript language definition
public func moonscriptLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "if then not for in while do return else elseif break continue switch and or unless when class extends super local import export from using" as Any, "literal": "true false nil" as Any, "built_in": "_G _VERSION assert collectgarbage dofile error getfenv getmetatable ipairs load loadfile loadstring module next pairs pcall print rawequal rawget rawset require select setfenv setmetatable tonumber tostring type unpack xpcall coroutine debug io math os package string table" as Any])

    lang.name = "MoonScript"
    lang.aliases = ["moon"]
    lang.keywords = keywords1
    lang.illegal = .regex("\\/\\*")
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("--")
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
            mode.scope = .single("function")
            mode.begin = .regex("^\\s*[A-Za-z$_][0-9A-Za-z$_]*\\s*=\\s*(\\(.*\\)\\s*)?\\B[-=]>")
            mode.end = .regex("[-=]>")
            mode.returnBegin = true
            mode.contains = [
                .mode(mode7),
                .mode(mode8),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[\\(,:=]\\s*")
            mode.relevance = 0
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("function")
                    mode.begin = .regex("(\\(.*\\)\\s*)?\\B[-=]>")
                    mode.end = .regex("[-=]>")
                    mode.returnBegin = true
                    mode.contains = [
                        .mode(mode8),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.beginKeywords = "class"
            mode.end = .regex("$")
            mode.illegal = .regex("[\\:=\"\\[\\]]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "extends"
                    mode.endsWithParent = true
                    mode.illegal = .regex("[\\:=\"\\[\\]]")
                    mode.contains = [
                        .mode(mode7),
                    ]
                    return mode
                }()),
                .mode(mode7),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("name")
            mode.begin = .regex("[A-Za-z$_][0-9A-Za-z$_]*:")
            mode.end = .regex(":")
            mode.returnBegin = true
            mode.returnEnd = true
            mode.relevance = 0
            return mode
        }()),
    ]

    mode1.scope = .single("number")
    mode1.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode1.relevance = 0
    mode1.starts = {
        let mode = Mode()
        mode.end = .regex("(\\s*/)?")
        mode.relevance = 0
        return mode
    }()

    mode2.scope = .single("string")
    mode2.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode(mode3),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("#\\{")
                    mode.end = .regex("\\}")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode2),
                        .mode(mode4),
                        .mode(mode5),
                        .mode(mode6),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
    ]

    mode3.begin = .regex("\\\\[\\s\\S]")
    mode3.relevance = 0

    mode4.scope = .single("built_in")
    mode4.begin = .regex("@__[a-zA-Z]\\w*")

    mode5.begin = .regex("@[a-zA-Z]\\w*")

    mode6.begin = .regex("[a-zA-Z]\\w*\\\\[a-zA-Z]\\w*")

    mode7.scope = .single("title")
    mode7.begin = .regex("[A-Za-z$_][0-9A-Za-z$_]*")
    mode7.relevance = 0

    mode8.scope = .single("params")
    mode8.begin = .regex("\\([^\\(]")
    mode8.returnBegin = true
    mode8.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.keywords = keywords1
            mode.contains = [
                .selfReference,
                .mode(mode1),
                .mode(mode2),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
            ]
            return mode
        }()),
    ]

    return lang
}

/// Register moonscript language
public extension HighlightJS {
    func registerMoonscript() {
        registerLanguage("moonscript", definition: moonscriptLanguage)
    }
}
