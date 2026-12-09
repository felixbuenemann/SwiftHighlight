// Auto-generated from highlight.js
// Language: cal

import Foundation

/// cal language definition
public func calLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()

    lang.name = "C/AL"
    lang.caseInsensitive = true
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["div", "mod", "in", "and", "or", "not", "xor", "asserterror", "begin", "case", "do", "downto", "else", "end", "exit", "for", "local", "if", "of", "repeat", "then", "to", "until", "while", "with", "var"] as Any, "literal": "false true" as Any])
    lang.illegal = .regex("\\/\\*")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("[\\w]+(?=\\=)")
            mode.scope = .single("attribute")
            mode.relevance = 0
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\b\\d+(\\.\\d+)?(DT|D|T)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }()),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("OBJECT"), .regex("\\s+"), .regex("(?:Table|Form|Report|Dataport|Codeunit|XMLport|MenuSuite|Page|Query)"), .regex("\\s+"), .regex("\\d+"), .regex("\\s+(?=[^\\s])"), .regex(".*"), .regex("$")])
            mode.relevance = 3
            mode.scope = .multi([1: "keyword", 3: "type", 5: "number", 7: "title"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("procedure"), .regex("\\s+"), .regex("[a-zA-Z_][\\w@]*"), .regex("\\s*")])
            mode.scope = .multi([1: "keyword", 3: "title.function"])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["div", "mod", "in", "and", "or", "not", "xor", "asserterror", "begin", "case", "do", "downto", "else", "end", "exit", "for", "local", "if", "of", "repeat", "then", "to", "until", "while", "with", "var"] as Any])
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode2),
                        .mode(mode3),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("comment")
                    mode.begin = .regex("//")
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
                    mode.scope = .single("comment")
                    mode.begin = .regex("\\{")
                    mode.end = .regex("\\}")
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
                    mode.scope = .single("comment")
                    mode.begin = .regex("\\(\\*")
                    mode.end = .regex("\\*\\)")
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
                    mode.relevance = 10
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("string")
    mode1.begin = .regex("'")
    mode1.end = .regex("'")
    mode1.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("''")
            return mode
        }()),
    ]

    mode2.scope = .single("string")
    mode2.begin = .regex("(#\\d+)+")

    mode3.scope = .single("number")
    mode3.begin = .regex("\\b\\d+(\\.\\d+)?")
    mode3.relevance = 0

    return lang
}

/// Register cal language
public extension HighlightJS {
    func registerCal() {
        registerLanguage("cal", definition: calLanguage)
    }
}
