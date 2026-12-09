// Auto-generated from highlight.js
// Language: yaml

import Foundation

/// yaml language definition
public func yamlLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()
    let mode9 = Mode()
    let mode10 = Mode()
    let mode11 = Mode()
    let mode12 = Mode()
    let mode13 = Mode()
    let mode14 = Mode()
    let mode15 = Mode()
    let mode16 = Mode()
    let mode17 = Mode()
    let mode18 = Mode()
    let mode19 = Mode()
    let mode20 = Mode()
    let mode21 = Mode()

    lang.name = "YAML"
    lang.caseInsensitive = true
    lang.aliases = ["yml"]
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode18),
        .mode(mode19),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.relevance = 0
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\S+")
                    return mode
                }(),
            ]
            mode.contains = [
                .mode(mode20),
                .mode(mode21),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("attr")
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("[\\w*@][\\w*@ :()\\./-]*:(?=[ \\t]|$)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"[\\w*@][\\w*@ :()\\./-]*\":(?=[ \\t]|$)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'[\\w*@][\\w*@ :()\\./-]*':(?=[ \\t]|$)")
            return mode
        }(),
    ]

    mode2.scope = .single("meta")
    mode2.begin = .regex("^---\\s*$")
    mode2.relevance = 10

    mode3.scope = .single("string")
    mode3.begin = .regex("[\\|>]([1-9]?[+-])?(?:[ ]*\\n)+( +)[^ ][^\\n]*\\n(?:(?:[ ]*\\n)*\\2[^\\n]+\\n?)*")

    mode4.begin = .regex("<%[%=-]?")
    mode4.end = .regex("[%-]?%>")
    mode4.subLanguage = .single("ruby")
    mode4.excludeBegin = true
    mode4.excludeEnd = true
    mode4.relevance = 0

    mode5.scope = .single("type")
    mode5.begin = .regex("!\\w+![\\w#;/?:@&=+$,.~*'()\\[\\]]+")

    mode6.scope = .single("type")
    mode6.begin = .regex("!<[\\w#;/?:@&=+$,.~*'()\\[\\]]+>")

    mode7.scope = .single("type")
    mode7.begin = .regex("![\\w#;/?:@&=+$,.~*'()\\[\\]]+")

    mode8.scope = .single("type")
    mode8.begin = .regex("!![\\w#;/?:@&=+$,.~*'()\\[\\]]+")

    mode9.scope = .single("meta")
    mode9.match = .regex("&\\w[^\\s,\\[\\]{}]*")
    mode9.onBegin = GrammarCallbacks.yamlNode

    mode10.scope = .single("meta")
    mode10.match = .regex("\\*\\w[^\\s,\\[\\]{}]*")
    mode10.onBegin = GrammarCallbacks.yamlNode

    mode11.scope = .single("bullet")
    mode11.begin = .regex("-(?=[ ]|$)")
    mode11.relevance = 0

    mode12.scope = .single("comment")
    mode12.begin = .regex("#")
    mode12.end = .regex("$")
    mode12.contains = [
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

    mode13.beginKeywords = "true false yes no null"
    mode13.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "literal": "true false yes no null" as Any])

    mode14.scope = .single("number")
    mode14.begin = .regex("\\b[0-9]{4}(-[0-9][0-9]){0,2}([Tt \\t][0-9][0-9]?(:[0-9][0-9]){2})?(\\.[0-9]*)?([ \\t])*(Z|[-+][0-9][0-9]?(:[0-9][0-9])?)?\\b")

    mode15.scope = .single("number")
    mode15.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)\\b")
    mode15.relevance = 0

    mode16.begin = .regex("\\{")
    mode16.end = .regex("\\}")
    mode16.contains = [
        .mode(mode17),
    ]
    mode16.illegal = .regex("\\n")
    mode16.relevance = 0

    mode17.end = .regex(",")
    mode17.endsWithParent = true
    mode17.excludeEnd = true
    mode17.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "true false yes no null" as Any])
    mode17.relevance = 0
    mode17.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode18),
        .mode(mode19),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.relevance = 0
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("'")
                    mode.end = .regex("'")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("''")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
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
                    mode.begin = .regex("[^\\s,{}\\[\\]]+")
                    return mode
                }(),
            ]
            mode.contains = [
                .mode(mode20),
                .mode(mode21),
            ]
            return mode
        }()),
    ]

    mode18.begin = .regex("\\[")
    mode18.end = .regex("\\]")
    mode18.contains = [
        .mode(mode17),
    ]
    mode18.illegal = .regex("\\n")
    mode18.relevance = 0

    mode19.scope = .single("string")
    mode19.relevance = 0
    mode19.begin = .regex("'")
    mode19.end = .regex("'")
    mode19.contains = [
        .mode({
            let mode = Mode()
            mode.match = .regex("''")
            mode.scope = .single("char.escape")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode20.begin = .regex("\\\\[\\s\\S]")
    mode20.relevance = 0

    mode21.scope = .single("template-variable")
    mode21.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\{\\{")
            mode.end = .regex("\\}\\}")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%\\{")
            mode.end = .regex("\\}")
            return mode
        }(),
    ]

    return lang
}

/// Register yaml language
public extension HighlightJS {
    func registerYaml() {
        registerLanguage("yaml", definition: yamlLanguage)
    }
}
