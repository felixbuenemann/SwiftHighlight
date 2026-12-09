// Auto-generated from highlight.js
// Language: haml

import Foundation

/// haml language definition
public func hamlLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()

    lang.name = "HAML"
    lang.caseInsensitive = true
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^!!!( (5|1\\.1|Strict|Frameset|Basic|Mobile|RDFa|XML\\b.*))?$")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^\\s*(!=#|=#|-#|/).*$")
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
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^\\s*(-|=|!=)(?!#)")
            mode.end = .regex("$")
            mode.subLanguage = .single("ruby")
            mode.excludeBegin = true
            mode.excludeEnd = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("tag")
            mode.begin = .regex("^\\s*%")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("selector-tag")
                    mode.begin = .regex("\\w+")
                    return mode
                }()),
                .mode(mode1),
                .mode(mode2),
                .mode(mode3),
                .mode(mode7),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("tag")
            mode.begin = .regex("^\\s*(?=[.#][\\w-])")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
                .mode(mode3),
                .mode(mode7),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^\\s*[=~]\\s*")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("#\\{")
            mode.end = .regex("\\}")
            mode.subLanguage = .single("ruby")
            mode.excludeBegin = true
            mode.excludeEnd = true
            return mode
        }()),
    ]

    mode1.scope = .single("selector-id")
    mode1.match = .regex("#[\\w-]+")

    mode2.scope = .single("selector-class")
    mode2.match = .regex("\\.[\\w-]+")

    mode3.begin = .regex("\\{")
    mode3.end = .regex("\\}")
    mode3.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex(":\\w+\\s*=>")
            mode.end = .regex(",\\s+")
            mode.returnBegin = true
            mode.endsWithParent = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("attr")
                    mode.match = .regex(":\\w+")
                    return mode
                }()),
                .mode(mode4),
                .mode(mode6),
                .mode({
                    let mode = Mode()
                    mode.match = .regex("\\w+")
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    mode4.scope = .single("string")
    mode4.begin = .regex("'")
    mode4.end = .regex("'")
    mode4.illegal = .regex("\\n")
    mode4.contains = [
        .mode(mode5),
    ]

    mode5.begin = .regex("\\\\[\\s\\S]")
    mode5.relevance = 0

    mode6.scope = .single("string")
    mode6.begin = .regex("\"")
    mode6.end = .regex("\"")
    mode6.illegal = .regex("\\n")
    mode6.contains = [
        .mode(mode5),
    ]

    mode7.begin = .regex("\\(")
    mode7.end = .regex("\\)")
    mode7.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\w+\\s*=")
            mode.end = .regex("\\s+")
            mode.returnBegin = true
            mode.endsWithParent = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("attr")
                    mode.match = .regex("\\w+")
                    return mode
                }()),
                .mode(mode4),
                .mode(mode6),
                .mode({
                    let mode = Mode()
                    mode.match = .regex("\\w+")
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    return lang
}

/// Register haml language
public extension HighlightJS {
    func registerHaml() {
        registerLanguage("haml", definition: hamlLanguage)
    }
}
