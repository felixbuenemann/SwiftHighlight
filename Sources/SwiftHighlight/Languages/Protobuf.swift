// Auto-generated from highlight.js
// Language: protobuf

import Foundation

/// protobuf language definition
public func protobufLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "Protocol Buffers"
    lang.aliases = ["proto"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["package", "import", "option", "optional", "required", "repeated", "group", "oneof"] as Any, "type": ["double", "float", "int32", "int64", "uint32", "uint64", "sint32", "sint64", "fixed32", "fixed64", "sfixed32", "sfixed64", "bool", "string", "bytes"] as Any, "literal": ["true", "false"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\\\[\\s\\S]")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\b\\d+(\\.\\d+)?")
            mode.relevance = 0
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
            mode.begin = .regex("/\\*")
            mode.end = .regex("\\*/")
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
            mode.match = .array([.regex("(message|enum|service)\\s+"), .regex("[a-zA-Z]\\w*")])
            mode.scope = .multi([1: "keyword", 2: "title.class"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.beginKeywords = "rpc"
            mode.end = .regex("[{;]")
            mode.excludeEnd = true
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "rpc returns" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^\\s*[A-Z_]+(?=\\s*=[^\\n]+;$)")
            return mode
        }()),
    ]

    return lang
}

/// Register protobuf language
public extension HighlightJS {
    func registerProtobuf() {
        registerLanguage("protobuf", definition: protobufLanguage)
    }
}
