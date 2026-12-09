// Auto-generated from highlight.js
// Language: roboconf

import Foundation

/// roboconf language definition
public func roboconfLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()

    lang.name = "Roboconf"
    lang.aliases = ["graph", "instances"]
    lang.caseInsensitive = true
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "import" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("^facet [a-zA-Z-_][^\\n{]+\\{")
            mode.end = .regex("\\}")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "facet" as Any])
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^\\s*instance of [a-zA-Z-_][^\\n{]+\\{")
            mode.end = .regex("\\}")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "name count channels instance-data instance-state instance of" as Any])
            mode.illegal = .regex("\\S")
            mode.contains = [
                .selfReference,
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^[a-zA-Z-_][^\\n{]+\\{")
            mode.end = .regex("\\}")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode(mode2),
    ]

    mode1.scope = .single("attribute")
    mode1.begin = .regex("[a-zA-Z-_]+")
    mode1.end = .regex("\\s*:")
    mode1.excludeEnd = true
    mode1.starts = {
        let mode = Mode()
        mode.end = .regex(";")
        mode.relevance = 0
        mode.contains = [
            .mode({
                let mode = Mode()
                mode.scope = .single("variable")
                mode.begin = .regex("\\.[a-zA-Z-_]+")
                return mode
            }()),
            .mode({
                let mode = Mode()
                mode.scope = .single("keyword")
                mode.begin = .regex("\\(optional\\)")
                return mode
            }()),
        ]
        return mode
    }()

    mode2.scope = .single("comment")
    mode2.begin = .regex("#")
    mode2.end = .regex("$")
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

    return lang
}

/// Register roboconf language
public extension HighlightJS {
    func registerRoboconf() {
        registerLanguage("roboconf", definition: roboconfLanguage)
    }
}
