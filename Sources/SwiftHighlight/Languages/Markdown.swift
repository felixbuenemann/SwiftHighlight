// Auto-generated from highlight.js
// Language: markdown

import Foundation

/// markdown language definition
public func markdownLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()

    lang.name = "Markdown"
    lang.aliases = ["md", "mkdown", "mkd"]
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("section")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("^#{1,6}")
                    mode.end = .regex("$")
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode2),
                        .mode(mode3),
                        .mode(mode8),
                    ]
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?=^.+?\\n[=-]{2,}$)")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("^[=-]*$")
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("^")
                            mode.end = .regex("\\n")
                            mode.contains = [
                                .mode(mode1),
                                .mode(mode2),
                                .mode(mode3),
                                .mode(mode8),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("bullet")
            mode.begin = .regex("^[ \t]*([*+-]|(\\d+\\.))(?=\\s+)")
            mode.end = .regex("\\s+")
            mode.excludeEnd = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("^ {0,3}([-*_])[ \\t]*(?:\\1[ \\t]*){2,}$")
            return mode
        }()),
        .mode(mode3),
        .mode(mode8),
        .mode({
            let mode = Mode()
            mode.scope = .single("quote")
            mode.begin = .regex("^>\\s+")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
                .mode(mode3),
                .mode(mode8),
            ]
            mode.end = .regex("$")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("code")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("(`{3,})[^`](.|\\n)*?\\1`*[ ]*")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(~{3,})[^~](.|\\n)*?\\1~*[ ]*")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("```")
                    mode.end = .regex("```+[ ]*$")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("~~~")
                    mode.end = .regex("~~~+[ ]*$")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("`.+?`")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?=^( {4}|\\t))")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("^( {4}|\\t)")
                            mode.end = .regex("(\\n)$")
                            return mode
                        }()),
                    ]
                    mode.relevance = 0
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^\\[[^\\n]+\\]:")
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("symbol")
                    mode.begin = .regex("\\[")
                    mode.end = .regex("\\]")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("link")
                    mode.begin = .regex(":\\s*")
                    mode.end = .regex("$")
                    mode.excludeBegin = true
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("literal")
            mode.match = .regex("&([a-zA-Z0-9]+|#[0-9]{1,7}|#[Xx][0-9a-fA-F]{1,6});")
            return mode
        }()),
    ]

    mode1.begin = .regex("<\\/?[A-Za-z_]")
    mode1.end = .regex(">")
    mode1.subLanguage = .single("xml")
    mode1.relevance = 0

    mode2.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\[.+?\\]\\[.*?\\]")
            mode.relevance = 0
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\[.+?\\]\\(((data|javascript|mailto):|(?:http|ftp)s?:\\/\\/).*?\\)")
            mode.relevance = 2
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\[.+?\\]\\([A-Za-z][A-Za-z0-9+.-]*:\\/\\/.*?\\)")
            mode.relevance = 2
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\[.+?\\]\\([./?&#].*?\\)")
            mode.relevance = 1
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\[.*?\\]\\(.*?\\)")
            mode.relevance = 0
            return mode
        }(),
    ]
    mode2.returnBegin = true
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("\\[(?=\\])")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.relevance = 0
            mode.begin = .regex("\\[")
            mode.end = .regex("\\]")
            mode.excludeBegin = true
            mode.returnEnd = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("link")
            mode.relevance = 0
            mode.begin = .regex("\\]\\(")
            mode.end = .regex("\\)")
            mode.excludeBegin = true
            mode.excludeEnd = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.relevance = 0
            mode.begin = .regex("\\]\\[")
            mode.end = .regex("\\]")
            mode.excludeBegin = true
            mode.excludeEnd = true
            return mode
        }()),
    ]

    mode3.scope = .single("strong")
    mode3.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("emphasis")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
            ]
            mode.variants = [
                mode4,
                mode5,
            ]
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
    ]
    mode3.variants = [
        mode6,
        mode7,
    ]

    mode4.begin = .regex("\\*(?![*\\s])")
    mode4.end = .regex("\\*")

    mode5.begin = .regex("_(?![_\\s])")
    mode5.end = .regex("_")
    mode5.relevance = 0

    mode6.begin = .regex("_{2}(?!\\s)")
    mode6.end = .regex("_{2}")

    mode7.begin = .regex("\\*{2}(?!\\s)")
    mode7.end = .regex("\\*{2}")

    mode8.scope = .single("emphasis")
    mode8.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("strong")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
            ]
            mode.variants = [
                mode6,
                mode7,
            ]
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
    ]
    mode8.variants = [
        mode4,
        mode5,
    ]

    return lang
}

/// Register markdown language
public extension HighlightJS {
    func registerMarkdown() {
        registerLanguage("markdown", definition: markdownLanguage)
    }
}
