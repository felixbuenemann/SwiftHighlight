// Auto-generated from highlight.js
// Language: xml

import Foundation

/// xml language definition
public func xmlLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()

    lang.name = "HTML, XML"
    lang.aliases = ["html", "xhtml", "rss", "atom", "xjb", "xsd", "xsl", "plist", "wsf", "svg"]
    lang.caseInsensitive = true
    lang.unicodeRegex = true
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("<![a-z]")
            mode.end = .regex(">")
            mode.relevance = 10
            mode.contains = [
                .mode(mode1),
                .mode(mode3),
                .mode(mode5),
                .mode(mode6),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\[")
                    mode.end = .regex("\\]")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("meta")
                            mode.begin = .regex("<![a-z]")
                            mode.end = .regex(">")
                            mode.contains = [
                                .mode(mode1),
                                .mode(mode6),
                                .mode(mode3),
                                .mode(mode5),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("<!--")
            mode.end = .regex("-->")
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
        .mode({
            let mode = Mode()
            mode.begin = .regex("<!\\[CDATA\\[")
            mode.end = .regex("\\]\\]>")
            mode.relevance = 10
            return mode
        }()),
        .mode(mode7),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.end = .regex("\\?>")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("<\\?xml")
                    mode.relevance = 10
                    mode.contains = [
                        .mode(mode3),
                    ]
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("<\\?[a-z][a-z0-9]+")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("tag")
            mode.begin = .regex("<style(?=\\s|>)")
            mode.end = .regex(">")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "name": "style" as Any])
            mode.contains = [
                .mode(mode8),
            ]
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("<\\/style>")
                mode.returnEnd = true
                mode.subLanguage = .single("css")
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("tag")
            mode.begin = .regex("<script(?=\\s|>)")
            mode.end = .regex(">")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "name": "script" as Any])
            mode.contains = [
                .mode(mode8),
            ]
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("<\\/script>")
                mode.returnEnd = true
                mode.subLanguage = .single("javascript")
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("tag")
            mode.begin = .regex("<>|<\\/>")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("tag")
            mode.begin = .regex("<(?=[\\p{L}_](?:[\\p{L}0-9_.-]*:)?[\\p{L}0-9_.-]*(?:\\/>|>|\\s))")
            mode.end = .regex("\\/?>")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("name")
                    mode.begin = .regex("[\\p{L}_](?:[\\p{L}0-9_.-]*:)?[\\p{L}0-9_.-]*")
                    mode.relevance = 0
                    mode.starts = mode8
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("tag")
            mode.begin = .regex("<\\/(?=[\\p{L}_](?:[\\p{L}0-9_.-]*:)?[\\p{L}0-9_.-]*>)")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("name")
                    mode.begin = .regex("[\\p{L}_](?:[\\p{L}0-9_.-]*:)?[\\p{L}0-9_.-]*")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex(">")
                    mode.relevance = 0
                    mode.endsParent = true
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    mode1.begin = .regex("\\s")
    mode1.contains = [
        .mode(mode2),
    ]

    mode2.scope = .single("keyword")
    mode2.begin = .regex("#?[a-z_][a-z1-9_-]+")
    mode2.illegal = .regex("\\n")

    mode3.begin = .regex("\"")
    mode3.end = .regex("\"")
    mode3.illegal = .regex("\\n")
    mode3.contains = [
        .mode(mode4),
    ]
    mode3.scope = .single("string")

    mode4.begin = .regex("\\\\[\\s\\S]")
    mode4.relevance = 0

    mode5.begin = .regex("'")
    mode5.end = .regex("'")
    mode5.illegal = .regex("\\n")
    mode5.contains = [
        .mode(mode4),
    ]
    mode5.scope = .single("string")

    mode6.begin = .regex("\\(")
    mode6.contains = [
        .mode(mode2),
    ]
    mode6.end = .regex("\\)")

    mode7.scope = .single("symbol")
    mode7.begin = .regex("&[a-z]+;|&#[0-9]+;|&#x[a-f0-9]+;")

    mode8.endsWithParent = true
    mode8.illegal = .regex("<")
    mode8.relevance = 0
    mode8.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("attr")
            mode.begin = .regex("[\\p{L}0-9._:-]+")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("=\\s*")
            mode.relevance = 0
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.endsParent = true
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.begin = .regex("\"")
                            mode.end = .regex("\"")
                            mode.contains = [
                                .mode(mode7),
                            ]
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.begin = .regex("'")
                            mode.end = .regex("'")
                            mode.contains = [
                                .mode(mode7),
                            ]
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.begin = .regex("[^\\s\"'=<>`]+")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    return lang
}

/// Register xml language
public extension HighlightJS {
    func registerXml() {
        registerLanguage("xml", definition: xmlLanguage)
    }
}
