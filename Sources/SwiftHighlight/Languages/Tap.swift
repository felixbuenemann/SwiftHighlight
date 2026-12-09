// Auto-generated from highlight.js
// Language: tap

import Foundation

/// tap language definition
public func tapLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "Test Anything Protocol"
    lang.caseInsensitive = true
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("#")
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
            mode.scope = .single("meta")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("^TAP version (\\d+)$")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("^1\\.\\.(\\d+)$")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("---$")
            mode.end = .regex("\\.\\.\\.$")
            mode.subLanguage = .single("yaml")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex(" (\\d+) ")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("^ok")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("^not ok")
                    return mode
                }(),
            ]
            return mode
        }()),
    ]

    return lang
}

/// Register tap language
public extension HighlightJS {
    func registerTap() {
        registerLanguage("tap", definition: tapLanguage)
    }
}
