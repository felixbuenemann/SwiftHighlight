// Auto-generated from highlight.js
// Language: profile

import Foundation

/// profile language definition
public func profileLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()

    lang.name = "Python profiler"
    lang.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z_][\\da-zA-Z_]+\\.[\\da-zA-Z_]{1,3}")
            mode.end = .regex(":")
            mode.excludeEnd = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(ncalls|tottime|cumtime)")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "ncalls tottime|10 cumtime|10 filename" as Any])
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("function calls")
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode1),
            ]
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)$")
            mode.excludeBegin = true
            mode.excludeEnd = true
            mode.relevance = 0
            return mode
        }()),
    ]

    mode1.scope = .single("number")
    mode1.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode1.relevance = 0

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    return lang
}

/// Register profile language
public extension HighlightJS {
    func registerProfile() {
        registerLanguage("profile", definition: profileLanguage)
    }
}
