// Auto-generated from highlight.js
// Language: nestedtext

import Foundation

/// nestedtext language definition
public func nestedtextLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "Nested Text"
    lang.aliases = ["nt"]
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^\\s*(?=#)")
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
            mode.excludeBegin = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .array([.regex("^\\s*"), .regex("-"), .regex("[ ]"), .regex(".*$")])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("^\\s*"), .regex("-$")])
                    return mode
                }(),
            ]
            mode.scope = .multi([2: "bullet", 4: "string"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("^\\s*"), .regex(">"), .regex("[ ]"), .regex(".*$")])
            mode.scope = .multi([2: "punctuation", 4: "string"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("^\\s*(?=\\S)"), .regex("[^:]+"), .regex(":\\s*"), .regex("$")])
            mode.scope = .multi([2: "attribute", 3: "punctuation"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("^\\s*(?=\\S)"), .regex("[^:]*[^: ]"), .regex("[ ]*:"), .regex("[ ]"), .regex(".*$")])
            mode.scope = .multi([2: "attribute", 3: "punctuation", 5: "string"])
            return mode
        }()),
    ]

    return lang
}

/// Register nestedtext language
public extension HighlightJS {
    func registerNestedtext() {
        registerLanguage("nestedtext", definition: nestedtextLanguage)
    }
}
