// Auto-generated from highlight.js
// Language: qml

import Foundation

/// qml language definition
public func qmlLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()

    lang.name = "QML"
    lang.aliases = ["qt"]
    lang.caseInsensitive = false
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "in of on if for while finally var new function do return void else break catch instanceof with throw case default try this switch continue typeof delete let yield const export super debugger as async await import" as Any, "literal": "true false null undefined NaN Infinity" as Any, "built_in": "eval isFinite isNaN parseFloat parseInt decodeURI decodeURIComponent encodeURI encodeURIComponent escape unescape Object Function Boolean Error EvalError InternalError RangeError ReferenceError StopIteration SyntaxError TypeError URIError Number Math Date String RegExp Array Float32Array Float64Array Int16Array Int32Array Int8Array Uint16Array Uint32Array Uint8Array Uint8ClampedArray ArrayBuffer DataView JSON Intl arguments require module console window document Symbol Set Map WeakSet WeakMap Proxy Reflect Behavior bool color coordinate date double enumeration font geocircle georectangle geoshape int list matrix4x4 parent point quaternion real rect size string url variant vector2d vector3d vector4d Promise" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.match = .regex("^[^\\S\\r\\n\\u2028\\u2029]*['\"]use (strict|asm)['\"]")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode1),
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
            mode.scope = .single("string")
            mode.begin = .regex("`")
            mode.end = .regex("`")
            mode.contains = [
                .mode(mode1),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\$\\{")
                    mode.end = .regex("\\}")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode(mode2),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("\\b(0[bB][01]+)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\b(0[oO][0-7]+)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
                    return mode
                }(),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(!|!=|!==|%|%=|&|&&|&=|\\*|\\*=|\\+|\\+=|,|-|-=|/=|/|:|;|<<|<<=|<=|<|===|==|=|>>>=|>>=|>=|>>>|>>|>|\\?|\\[|\\{|\\(|\\^|\\^=|\\||\\|=|\\|\\||~|\\b(case|return|throw)\\b)\\s*")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "return throw case" as Any])
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("regexp")
                    mode.begin = .regex("\\/(?=[^/\\n]*\\/)")
                    mode.end = .regex("\\/[gimuy]*")
                    mode.contains = [
                        .mode(mode1),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\[")
                            mode.end = .regex("\\]")
                            mode.relevance = 0
                            mode.contains = [
                                .mode(mode1),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("<")
                    mode.end = .regex(">\\s*[);\\]]")
                    mode.relevance = 0
                    mode.subLanguage = .single("xml")
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.begin = .regex("\\bsignal\\b")
            mode.starts = {
                let mode = Mode()
                mode.scope = .single("string")
                mode.end = .regex("(\\(|:|=|;|,|//|/\\*|$)")
                mode.returnEnd = true
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.begin = .regex("\\bproperty\\b")
            mode.starts = {
                let mode = Mode()
                mode.scope = .single("string")
                mode.end = .regex("(:|=|;|,|//|/\\*|$)")
                mode.returnEnd = true
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.beginKeywords = "function"
            mode.end = .regex("\\{")
            mode.excludeEnd = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[A-Za-z$_][0-9A-Za-z$_]*")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.contains = [
                        .mode(mode2),
                        .mode(mode3),
                    ]
                    return mode
                }()),
            ]
            mode.illegal = .regex("\\[|%")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\.[a-zA-Z]\\w*")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attribute")
            mode.begin = .regex("\\bid\\s*:")
            mode.starts = {
                let mode = Mode()
                mode.scope = .single("string")
                mode.end = .regex("[a-zA-Z_][a-zA-Z0-9\\._]*")
                mode.returnEnd = false
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z_][a-zA-Z0-9\\._]*\\s*:")
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("attribute")
                    mode.begin = .regex("[a-zA-Z_][a-zA-Z0-9\\._]*")
                    mode.end = .regex("\\s*:")
                    mode.excludeEnd = true
                    mode.relevance = 0
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z_][a-zA-Z0-9\\._]*\\s*\\{")
            mode.end = .regex("\\{")
            mode.returnBegin = true
            mode.relevance = 0
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-zA-Z_][a-zA-Z0-9\\._]*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
    ]
    lang.illegal = .regex("#")

    mode1.begin = .regex("\\\\[\\s\\S]")
    mode1.relevance = 0

    mode2.scope = .single("comment")
    mode2.begin = .regex("//")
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

    mode3.scope = .single("comment")
    mode3.begin = .regex("/\\*")
    mode3.end = .regex("\\*/")
    mode3.contains = [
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

/// Register qml language
public extension HighlightJS {
    func registerQml() {
        registerLanguage("qml", definition: qmlLanguage)
    }
}
