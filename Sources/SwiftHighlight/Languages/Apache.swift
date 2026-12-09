// Auto-generated from highlight.js
// Language: apache

import Foundation

/// apache language definition
public func apacheLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()

    lang.name = "Apache config"
    lang.aliases = ["apacheconf"]
    lang.caseInsensitive = true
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
            mode.scope = .single("section")
            mode.begin = .regex("<\\/?")
            mode.end = .regex(">")
            mode.contains = [
                .mode(mode1),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("number")
                    mode.begin = .regex(":\\d{1,5}")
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
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attribute")
            mode.begin = .regex("\\w+")
            mode.relevance = 0
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "_": ["order", "deny", "allow", "setenv", "rewriterule", "rewriteengine", "rewritecond", "documentroot", "sethandler", "errordocument", "loadmodule", "options", "header", "listen", "serverroot", "servername"] as Any])
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("$")
                mode.relevance = 0
                mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "literal": "on off all deny allow" as Any])
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.scope = .single("punctuation")
                        mode.match = .regex("\\\\\\n")
                        return mode
                    }()),
                    .mode({
                        let mode = Mode()
                        mode.scope = .single("meta")
                        mode.begin = .regex("\\s\\[")
                        mode.end = .regex("\\]$")
                        return mode
                    }()),
                    .mode({
                        let mode = Mode()
                        mode.scope = .single("variable")
                        mode.begin = .regex("[\\$%]\\{")
                        mode.end = .regex("\\}")
                        mode.contains = [
                            .selfReference,
                            .mode({
                                let mode = Mode()
                                mode.scope = .single("number")
                                mode.begin = .regex("[$%]\\d+")
                                return mode
                            }()),
                        ]
                        return mode
                    }()),
                    .mode(mode1),
                    .mode({
                        let mode = Mode()
                        mode.scope = .single("number")
                        mode.begin = .regex("\\b\\d+")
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
                ]
                return mode
            }()
            return mode
        }()),
    ]
    lang.illegal = .regex("\\S")

    mode1.scope = .single("number")
    mode1.begin = .regex("\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}(:\\d{1,5})?")

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    return lang
}

/// Register apache language
public extension HighlightJS {
    func registerApache() {
        registerLanguage("apache", definition: apacheLanguage)
    }
}
