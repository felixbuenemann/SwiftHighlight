// Auto-generated from highlight.js
// Language: nginx

import Foundation

/// nginx language definition
public func nginxLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()

    lang.name = "Nginx config"
    lang.aliases = ["nginxconf"]
    lang.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "upstream location"
            mode.end = .regex(";|\\{")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
                .mode(mode8),
                .mode(mode4),
            ]
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "section": "upstream location" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("section")
            mode.begin = .regex("[a-zA-Z_]\\w*(?=\\s+\\{)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(?=[a-zA-Z_]\\w*\\s)")
            mode.end = .regex(";|\\{")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("attribute")
                    mode.begin = .regex("[a-zA-Z_]\\w*")
                    mode.starts = {
                        let mode = Mode()
                        mode.endsWithParent = true
                        mode.keywords = .grouped(["$pattern": "[a-z_]{2,}|\\/dev\\/poll" as Any, "literal": ["on", "off", "yes", "no", "true", "false", "none", "blocked", "debug", "info", "notice", "warn", "error", "crit", "select", "break", "last", "permanent", "redirect", "kqueue", "rtsig", "epoll", "poll", "/dev/poll"] as Any])
                        mode.relevance = 0
                        mode.illegal = .regex("=>")
                        mode.contains = [
                            .mode(mode1),
                            .mode(mode2),
                            .mode(mode5),
                            .mode(mode6),
                            .mode(mode7),
                            .mode(mode8),
                            .mode(mode4),
                        ]
                        return mode
                    }()
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
    ]
    lang.illegal = .regex("[^\\s\\}\\{]")

    mode1.scope = .single("comment")
    mode1.begin = .regex("#")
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

    mode2.scope = .single("string")
    mode2.contains = [
        .mode(mode3),
        .mode(mode4),
    ]
    mode2.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }(),
    ]

    mode3.begin = .regex("\\\\[\\s\\S]")
    mode3.relevance = 0

    mode4.scope = .single("variable")
    mode4.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\d+")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\{\\w+\\}")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("[$@][a-zA-Z_]\\w*")
            return mode
        }(),
    ]

    mode5.begin = .regex("([a-z]+):/")
    mode5.end = .regex("\\s")
    mode5.endsWithParent = true
    mode5.excludeEnd = true
    mode5.contains = [
        .mode(mode4),
    ]

    mode6.scope = .single("regexp")
    mode6.contains = [
        .mode(mode3),
        .mode(mode4),
    ]
    mode6.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\s\\^")
            mode.end = .regex("\\s|\\{|;")
            mode.returnEnd = true
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("~\\*?\\s+")
            mode.end = .regex("\\s|\\{|;")
            mode.returnEnd = true
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\*(\\.[a-z\\-]+)+")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([a-z\\-]+\\.)+\\*")
            return mode
        }(),
    ]

    mode7.scope = .single("number")
    mode7.begin = .regex("\\b\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}(:\\d{1,5})?\\b")

    mode8.scope = .single("number")
    mode8.begin = .regex("\\b\\d+[kKmMgGdshdwy]?\\b")
    mode8.relevance = 0

    return lang
}

/// Register nginx language
public extension HighlightJS {
    func registerNginx() {
        registerLanguage("nginx", definition: nginxLanguage)
    }
}
