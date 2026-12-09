// Auto-generated from highlight.js
// Language: ini

import Foundation

/// ini language definition
public func iniLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()

    lang.name = "TOML, also INI"
    lang.aliases = ["toml"]
    lang.caseInsensitive = true
    lang.illegal = .regex("\\S")
    lang.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("section")
            mode.begin = .regex("\\[+")
            mode.end = .regex("\\]+")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(?:[A-Za-z0-9_-]+|\"(\\\\\"|[^\"])*\"|'[^']*')(\\s*\\.\\s*(?:[A-Za-z0-9_-]+|\"(\\\\\"|[^\"])*\"|'[^']*'))*(?=\\s*=\\s*[^#\\s])")
            mode.scope = .single("attr")
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("$")
                mode.contains = [
                    .mode(mode1),
                    .mode({
                        let mode = Mode()
                        mode.begin = .regex("\\[")
                        mode.end = .regex("\\]")
                        mode.contains = [
                            .mode(mode1),
                            .mode(mode2),
                            .mode(mode3),
                            .mode(mode4),
                            .mode(mode5),
                            .selfReference,
                        ]
                        mode.relevance = 0
                        return mode
                    }()),
                    .mode(mode2),
                    .mode(mode3),
                    .mode(mode4),
                    .mode(mode5),
                ]
                return mode
            }()
            return mode
        }()),
    ]

    mode1.scope = .single("comment")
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
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex(";")
            mode.end = .regex("$")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#")
            mode.end = .regex("$")
            return mode
        }(),
    ]

    mode2.scope = .single("literal")
    mode2.begin = .regex("\\bon|off|true|false|yes|no\\b")

    mode3.scope = .single("variable")
    mode3.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$[\\w\\d\"][\\w\\d_]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\{(.*?)\\}")
            return mode
        }(),
    ]

    mode4.scope = .single("string")
    mode4.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]
    mode4.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'''")
            mode.end = .regex("'''")
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }(),
    ]

    mode5.scope = .single("number")
    mode5.relevance = 0
    mode5.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("([+-]+)?[\\d]+_[\\d_]+")
            mode.onBegin = GrammarCallbacks.iniNumber
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b\\d+(\\.\\d+)?")
            mode.onBegin = GrammarCallbacks.iniNumber
            return mode
        }(),
    ]

    return lang
}

/// Register ini language
public extension HighlightJS {
    func registerIni() {
        registerLanguage("ini", definition: iniLanguage)
    }
}
