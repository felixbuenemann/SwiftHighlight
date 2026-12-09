// Auto-generated from highlight.js
// Language: scala

import Foundation

/// scala language definition
public func scalaLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()

    lang.name = "Scala"
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "literal": "true false null" as Any, "keyword": "type yield lazy override def with val var sealed abstract private trait object if then forSome for while do throw finally protected extends import final return else break new catch super class case package default try this match continue throws implicit export enum given transparent" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("//>"), .regex("\\s+"), .regex("using"), .regex("\\s+"), .regex("\\S+")])
            mode.beginScope = .multi([1: "comment", 3: "keyword", 5: "type"])
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("\\S+")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("\"\"\"")
                    mode.end = .regex("\"\"\"")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"")
                    mode.illegal = .regex("\\n")
                    mode.contains = [
                        .mode(mode3),
                    ]
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("[a-z]+\"")
                    mode.end = .regex("\"")
                    mode.illegal = .regex("\\n")
                    mode.contains = [
                        .mode(mode3),
                        .mode(mode4),
                    ]
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("[a-z]+\"\"\"")
                    mode.end = .regex("\"\"\"")
                    mode.contains = [
                        .mode(mode4),
                    ]
                    mode.relevance = 10
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.beginKeywords = "def"
            mode.end = .regex("(?=[\\:={\\[(\\n;])")
            mode.contains = [
                .mode(mode6),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.beginKeywords = "class object trait type"
            mode.end = .regex("[\\:={\\[\\n;]")
            mode.excludeEnd = true
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "extends with"
                    mode.relevance = 10
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\[")
                    mode.end = .regex("\\]")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode1),
                        .mode(mode2),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode1),
                        .mode(mode2),
                    ]
                    return mode
                }()),
                .mode(mode6),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("^\\s*"), .regex("extension"), .regex("\\s+(?=[\\[(])")])
            mode.beginScope = .multi([2: "keyword"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("^\\s*"), .regex("end"), .regex("\\s+"), .regex("(extension\\b)?")])
            mode.beginScope = .multi([2: "keyword", 4: "keyword"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\.inline\\b")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\binline(?=\\s)")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "inline" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("\\(\\s*"), .regex("using"), .regex("\\s+(?!\\))")])
            mode.beginScope = .multi([2: "keyword"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("@[A-Za-z]+")
            return mode
        }()),
    ]

    mode1.scope = .single("comment")
    mode1.begin = .regex("//")
    mode1.end = .regex("$")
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

    mode2.scope = .single("comment")
    mode2.begin = .regex("/\\*")
    mode2.end = .regex("\\*/")
    mode2.contains = [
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

    mode3.begin = .regex("\\\\[\\s\\S]")
    mode3.relevance = 0

    mode4.scope = .single("subst")
    mode4.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$[A-Za-z0-9_]+")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\{")
            mode.end = .regex("\\}")
            return mode
        }(),
    ]

    mode5.scope = .single("type")
    mode5.begin = .regex("\\b[A-Z][A-Za-z0-9_]*")
    mode5.relevance = 0

    mode6.scope = .single("title")
    mode6.begin = .regex("[^0-9\\n\\t \"'(),.`{}\\[\\]:;][^\\n\\t \"'(),.`{}\\[\\]:;]+|[^0-9\\n\\t \"'(),.`{}\\[\\]:;=]")
    mode6.relevance = 0

    return lang
}

/// Register scala language
public extension HighlightJS {
    func registerScala() {
        registerLanguage("scala", definition: scalaLanguage)
    }
}
