// Auto-generated from highlight.js
// Language: handlebars

import Foundation

/// handlebars language definition
public func handlebarsLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[\\w.\\/]+" as Any, "built_in": ["action", "bindattr", "collection", "component", "concat", "debugger", "each", "each-in", "get", "hash", "if", "in", "input", "link-to", "loc", "log", "lookup", "mut", "outlet", "partial", "query-params", "render", "template", "textarea", "unbound", "unless", "view", "with", "yield"] as Any])

    lang.name = "Handlebars"
    lang.aliases = ["hbs", "html.hbs", "html.handlebars", "htmlbars"]
    lang.caseInsensitive = true
    lang.subLanguage = .single("xml")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\{\\{")
            mode.skip = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\\\(?=\\{\\{)")
            mode.skip = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\{\\{!--")
            mode.end = .regex("--\\}\\}")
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
            mode.begin = .regex("\\{\\{!")
            mode.end = .regex("\\}\\}")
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
            mode.scope = .single("template-tag")
            mode.begin = .regex("\\{\\{\\{\\{(?!\\/)")
            mode.end = .regex("\\}\\}\\}\\}")
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("\\{\\{\\{\\{\\/")
                mode.returnEnd = true
                mode.subLanguage = .single("xml")
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("template-tag")
            mode.begin = .regex("\\{\\{\\{\\{\\/")
            mode.end = .regex("\\}\\}\\}\\}")
            mode.contains = [
                .mode(mode10),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("template-tag")
            mode.begin = .regex("\\{\\{#")
            mode.end = .regex("\\}\\}")
            mode.contains = [
                .mode(mode1),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("template-tag")
            mode.begin = .regex("\\{\\{(?=else\\}\\})")
            mode.end = .regex("\\}\\}")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "else" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("template-tag")
            mode.begin = .regex("\\{\\{(?=else if)")
            mode.end = .regex("\\}\\}")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "else if" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("template-tag")
            mode.begin = .regex("\\{\\{\\/")
            mode.end = .regex("\\}\\}")
            mode.contains = [
                .mode(mode10),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("template-variable")
            mode.begin = .regex("\\{\\{\\{")
            mode.end = .regex("\\}\\}\\}")
            mode.contains = [
                .mode(mode11),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("template-variable")
            mode.begin = .regex("\\{\\{")
            mode.end = .regex("\\}\\}")
            mode.contains = [
                .mode(mode11),
            ]
            return mode
        }()),
    ]

    mode1.begin = .regex("(?:\\.|\\.\\/|\\/)?(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+)(?:(\\.|\\/)(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+))*")
    mode1.keywords = keywords1
    mode1.scope = .single("name")
    mode1.starts = {
        let mode = Mode()
        mode.contains = [
            .mode(mode2),
            .mode(mode3),
            .mode(mode5),
            .mode(mode6),
            .mode(mode7),
            .mode(mode8),
            .mode(mode9),
        ]
        mode.returnEnd = true
        mode.end = .regex("\\}\\}")
        return mode
    }()

    mode2.scope = .single("number")
    mode2.begin = .regex("\\b\\d+(\\.\\d+)?")
    mode2.relevance = 0

    mode3.scope = .single("string")
    mode3.begin = .regex("\"")
    mode3.end = .regex("\"")
    mode3.illegal = .regex("\\n")
    mode3.contains = [
        .mode(mode4),
    ]

    mode4.begin = .regex("\\\\[\\s\\S]")
    mode4.relevance = 0

    mode5.scope = .single("string")
    mode5.begin = .regex("'")
    mode5.end = .regex("'")
    mode5.illegal = .regex("\\n")
    mode5.contains = [
        .mode(mode4),
    ]

    mode6.begin = .regex("as\\s+\\|")
    mode6.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "as" as Any])
    mode6.end = .regex("\\|")
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\w+")
            return mode
        }()),
    ]

    mode7.scope = .single("attr")
    mode7.begin = .regex("(\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+)(?==)")
    mode7.relevance = 0
    mode7.starts = {
        let mode = Mode()
        mode.begin = .regex("=")
        mode.end = .regex("=")
        mode.starts = {
            let mode = Mode()
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode(mode5),
                .mode(mode8),
                .mode(mode9),
            ]
            return mode
        }()
        return mode
    }()

    mode8.begin = .regex("(?:\\.|\\.\\/|\\/)?(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+)(?:(\\.|\\/)(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+))*")
    mode8.keywords = .grouped(["$pattern": "[\\w.\\/]+" as Any, "literal": ["true", "false", "undefined", "null"] as Any])

    mode9.begin = .regex("\\(")
    mode9.end = .regex("\\)")
    mode9.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("(?:\\.|\\.\\/|\\/)?(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+)(?:(\\.|\\/)(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+))*")
            mode.scope = .single("name")
            mode.keywords = keywords1
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode(mode2),
                    .mode(mode3),
                    .mode(mode5),
                    .mode(mode6),
                    .mode(mode7),
                    .mode(mode8),
                    .mode(mode9),
                ]
                mode.returnEnd = true
                mode.end = .regex("\\)")
                return mode
            }()
            return mode
        }()),
    ]

    mode10.begin = .regex("(?:\\.|\\.\\/|\\/)?(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+)(?:(\\.|\\/)(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+))*")
    mode10.keywords = keywords1
    mode10.scope = .single("name")

    mode11.begin = .regex("(?:\\.|\\.\\/|\\/)?(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+)(?:(\\.|\\/)(?:\"\"|\"[^\"]+\"|''|'[^']+'|\\[\\]|\\[[^\\]]+\\]|[^\\s!\"#%&'()*+,.\\/;<=>@\\[\\\\\\]^`{|}~]+))*")
    mode11.scope = .single("name")
    mode11.keywords = keywords1
    mode11.starts = {
        let mode = Mode()
        mode.contains = [
            .mode(mode2),
            .mode(mode3),
            .mode(mode5),
            .mode(mode6),
            .mode(mode7),
            .mode(mode8),
            .mode(mode9),
        ]
        mode.returnEnd = true
        mode.end = .regex("\\}\\}")
        return mode
    }()

    return lang
}

/// Register handlebars language
public extension HighlightJS {
    func registerHandlebars() {
        registerLanguage("handlebars", definition: handlebarsLanguage)
    }
}
