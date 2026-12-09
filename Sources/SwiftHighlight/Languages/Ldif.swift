// Auto-generated from highlight.js
// Language: ldif

import Foundation

/// ldif language definition
public func ldifLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "LDIF"
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("attribute")
            mode.match = .regex("^dn(?=:)")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attribute")
            mode.match = .regex("^\\w+(?=:)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("literal")
            mode.match = .regex("^-")
            return mode
        }()),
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
    ]

    return lang
}

/// Register ldif language
public extension HighlightJS {
    func registerLdif() {
        registerLanguage("ldif", definition: ldifLanguage)
    }
}
