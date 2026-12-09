// Auto-generated from highlight.js
// Language: http

import Foundation

/// http language definition
public func httpLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()

    lang.name = "HTTP"
    lang.aliases = ["https"]
    lang.illegal = .regex("\\S")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("^(?=HTTP/([32]|1\\.[01]) \\d{3})")
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("meta")
                    mode.begin = .regex("HTTP/([32]|1\\.[01])")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("number")
                    mode.begin = .regex("\\b\\d{3}\\b")
                    return mode
                }()),
            ]
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("\\b\\B")
                mode.illegal = .regex("\\S")
                mode.contains = [
                    .mode(mode1),
                    .mode(mode3),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(?=^[A-Z]+ (.*?) HTTP/([32]|1\\.[01])$)")
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex(" ")
                    mode.end = .regex(" ")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("meta")
                    mode.begin = .regex("HTTP/([32]|1\\.[01])")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("keyword")
                    mode.begin = .regex("[A-Z]+")
                    return mode
                }()),
            ]
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("\\b\\B")
                mode.illegal = .regex("\\S")
                mode.contains = [
                    .mode(mode1),
                    .mode(mode3),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attribute")
            mode.begin = .regex("^[A-Za-z][A-Za-z0-9-]*(?=\\:\\s)")
            mode.starts = mode2
            mode.relevance = 0
            return mode
        }()),
    ]

    mode1.scope = .single("attribute")
    mode1.begin = .regex("^[A-Za-z][A-Za-z0-9-]*(?=\\:\\s)")
    mode1.starts = mode2

    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("punctuation")
            mode.begin = .regex(": ")
            mode.relevance = 0
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("$")
                mode.relevance = 0
                return mode
            }()
            return mode
        }()),
    ]

    mode3.begin = .regex("\\n\\n")
    mode3.starts = {
        let mode = Mode()
        mode.subLanguage = .multiple([])
        mode.endsWithParent = true
        return mode
    }()

    return lang
}

/// Register http language
public extension HighlightJS {
    func registerHttp() {
        registerLanguage("http", definition: httpLanguage)
    }
}
