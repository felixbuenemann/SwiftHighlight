// Auto-generated from highlight.js
// Language: haxe

import Foundation

/// haxe language definition
public func haxeLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()

    lang.name = "Haxe"
    lang.aliases = ["hx"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "abstract break case cast catch continue default do dynamic else enum extern final for function here if import in inline is macro never new override package private get set public return static super switch throw try typedef untyped using var while Int Float String Bool Dynamic Void Array" as Any, "built_in": "trace this" as Any, "literal": "true false null _" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.contains = [
                .mode(mode1),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\$\\{")
                    mode.end = .regex("\\}")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\$")
                    mode.end = .regex("\\W\\}")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode1),
            ]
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
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9_]+|(\\b\\d+(\\.[\\d_]*)?|\\.[\\d_]+)(([eE][-+]?\\d+)|i32|u32|i64|f64)?)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.begin = .regex("\\$[a-zA-Z_$][a-zA-Z0-9_$]*")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("@:?")
            mode.end = .regex("\\(|$")
            mode.excludeEnd = true
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("#")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "if else elseif end error" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex(":"), .regex("[ \\t]*"), .regex("(?!(?:true|false|null)\\b)[a-zA-Z_$][a-zA-Z0-9_$]*")])
            mode.scope = .multi([3: "type"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\bnew\\b"), .regex("\\s+"), .regex("[a-zA-Z_$][a-zA-Z0-9_$]*(?:\\.[a-zA-Z_$][a-zA-Z0-9_$]*)*")])
            mode.scope = .multi([1: "keyword", 3: "type"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title.class")
            mode.beginKeywords = "enum"
            mode.end = .regex("\\{")
            mode.contains = [
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title.class")
            mode.begin = .regex("\\babstract\\b(?=\\s*[a-zA-Z]\\w*\\s*\\()")
            mode.end = .regex("[\\{$]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("type")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("type")
                    mode.begin = .regex("from +")
                    mode.end = .regex("\\W")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("type")
                    mode.begin = .regex("to +")
                    mode.end = .regex("\\W")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    return mode
                }()),
                .mode(mode2),
            ]
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "abstract from to" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title.class")
            mode.begin = .regex("\\b(class|interface) +")
            mode.end = .regex("[\\{$]")
            mode.excludeEnd = true
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "class interface" as Any])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("keyword")
                    mode.begin = .regex("\\b(extends|implements) +")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "extends implements" as Any])
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("type")
                            mode.begin = .regex("[a-zA-Z]\\w*")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title.function")
            mode.beginKeywords = "function"
            mode.end = .regex("\\(")
            mode.excludeEnd = true
            mode.illegal = .regex("\\S")
            mode.contains = [
                .mode(mode2),
            ]
            return mode
        }()),
    ]
    lang.illegal = .regex("<\\/")

    mode1.begin = .regex("\\\\[\\s\\S]")
    mode1.relevance = 0

    mode2.scope = .single("title")
    mode2.begin = .regex("[a-zA-Z]\\w*")
    mode2.relevance = 0

    return lang
}

/// Register haxe language
public extension HighlightJS {
    func registerHaxe() {
        registerLanguage("haxe", definition: haxeLanguage)
    }
}
