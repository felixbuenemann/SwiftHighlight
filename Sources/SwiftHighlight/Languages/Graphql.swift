// Auto-generated from highlight.js
// Language: graphql

import Foundation

/// graphql language definition
public func graphqlLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "GraphQL"
    lang.aliases = ["gql"]
    lang.caseInsensitive = true
    lang.disableAutodetect = false
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["query", "mutation", "subscription", "type", "input", "schema", "directive", "interface", "union", "scalar", "fragment", "enum", "on"] as Any, "literal": ["true", "false", "null"] as Any])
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
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\\\[\\s\\S]")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\b\\d+(\\.\\d+)?")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("punctuation")
            mode.match = .regex("[.]{3}")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("punctuation")
            mode.begin = .regex("[\\!\\(\\)\\:\\=\\[\\]\\{\\|\\}]{1}")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.begin = .regex("\\$")
            mode.end = .regex("\\W")
            mode.excludeEnd = true
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.match = .regex("@\\w+")
            mode.excludeEnd = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("[_A-Za-z][_0-9A-Za-z]*(?=\\s*:)")
            mode.relevance = 0
            return mode
        }()),
    ]
    lang.illegal = .array([.regex("[;<']"), .regex("BEGIN")])

    return lang
}

/// Register graphql language
public extension HighlightJS {
    func registerGraphql() {
        registerLanguage("graphql", definition: graphqlLanguage)
    }
}
