// Auto-generated from highlight.js
// Language: properties

import Foundation

/// properties language definition
public func propertiesLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = ".properties"
    lang.disableAutodetect = true
    lang.caseInsensitive = true
    lang.illegal = .regex("\\S")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^\\s*[!#]")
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
            mode.returnBegin = true
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("([^\\\\:= \\t\\f\\n]|\\\\.)+[ \\t\\f]*[\\:=][ \\t\\f]*")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("([^\\\\:= \\t\\f\\n]|\\\\.)+[ \\t\\f]+")
                    return mode
                }(),
            ]
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("attr")
                    mode.begin = .regex("([^\\\\:= \\t\\f\\n]|\\\\.)+")
                    mode.endsParent = true
                    return mode
                }()),
            ]
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("([ \\t\\f]*[\\:=][ \\t\\f]*|[ \\t\\f]+)")
                mode.relevance = 0
                mode.starts = {
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.end = .regex("$")
                    mode.relevance = 0
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\\\\\\\")
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\\\\\n")
                            return mode
                        }()),
                    ]
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attr")
            mode.begin = .regex("([^\\\\:= \\t\\f\\n]|\\\\.)+[ \\t\\f]*$")
            return mode
        }()),
    ]

    return lang
}

/// Register properties language
public extension HighlightJS {
    func registerProperties() {
        registerLanguage("properties", definition: propertiesLanguage)
    }
}
