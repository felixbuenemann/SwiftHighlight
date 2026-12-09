// Auto-generated from highlight.js
// Language: dsconfig

import Foundation

/// dsconfig language definition
public func dsconfigLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "dsconfig" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.begin = .regex("^dsconfig")
            mode.end = .regex("\\s")
            mode.excludeEnd = true
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("built_in")
            mode.begin = .regex("(list|create|get|set|delete)-(\\w+)")
            mode.end = .regex("\\s")
            mode.excludeEnd = true
            mode.illegal = .regex("!@#$%^&*()")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("built_in")
            mode.begin = .regex("--(\\w+)")
            mode.end = .regex("\\s")
            mode.excludeEnd = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("[\\w\\-?]+:\\w+")
            mode.end = .regex("\\W")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\\w+(\\-\\w+)*")
            mode.end = .regex("(?=\\W)")
            mode.relevance = 0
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

/// Register dsconfig language
public extension HighlightJS {
    func registerDsconfig() {
        registerLanguage("dsconfig", definition: dsconfigLanguage)
    }
}
