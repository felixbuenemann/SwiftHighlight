// Auto-generated from highlight.js
// Language: gherkin

import Foundation

/// gherkin language definition
public func gherkinLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()

    lang.name = "Gherkin"
    lang.aliases = ["feature"]
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^[ \\t]*#")
            mode.end = .regex("$")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("^[ \\t]*"), .regex("@[^@\\s]+(?:[ \\t]+@[^@\\s]+)*")])
            mode.beginScope = .multi([2: "meta"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("^[ \\t]*\"\"\"\\w*")
                    mode.end = .regex("^[ \\t]*\"\"\"[ \\t]*$")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("^[ \\t]*```\\w*")
                    mode.end = .regex("^[ \\t]*```[ \\t]*$")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("^[ \\t]*"), .regex("(Feature|Business Need|Ability|Rule|Examples?|Scenario(?:s| Outline| Template)?|Background)"), .regex(":")])
            mode.beginScope = .multi([2: "keyword", 3: "punctuation"])
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("^[ \\t]*"), .regex("\\b(?:Given|When|Then|And|But)\\b")])
            mode.beginScope = .multi([2: "keyword"])
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("^[ \\t]*"), .regex("\\*(?=[ \\t])")])
            mode.beginScope = .multi([2: "keyword"])
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^[ \\t]*\\|")
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode1),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.match = .regex("[^|<\\n]+")
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("variable")
    mode1.begin = .regex("<[^>\\s]+>")

    mode2.scope = .single("string")
    mode2.begin = .regex("\"")
    mode2.end = .regex("\"")
    mode2.illegal = .regex("\\n")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]

    return lang
}

/// Register gherkin language
public extension HighlightJS {
    func registerGherkin() {
        registerLanguage("gherkin", definition: gherkinLanguage)
    }
}
