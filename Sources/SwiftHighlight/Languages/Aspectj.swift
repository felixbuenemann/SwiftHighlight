// Auto-generated from highlight.js
// Language: aspectj

import Foundation

/// aspectj language definition
public func aspectjLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["false", "synchronized", "int", "abstract", "float", "private", "char", "boolean", "static", "null", "if", "const", "for", "true", "while", "long", "throw", "strictfp", "finally", "protected", "import", "native", "final", "return", "void", "enum", "else", "extends", "implements", "break", "transient", "new", "catch", "instanceof", "byte", "super", "volatile", "case", "assert", "short", "package", "default", "double", "public", "try", "this", "switch", "continue", "throws", "privileged", "aspectOf", "adviceexecution", "proceed", "cflowbelow", "cflow", "initialization", "preinitialization", "staticinitialization", "withincode", "target", "within", "execution", "getWithinTypeName", "handler", "thisJoinPoint", "thisJoinPointStaticPart", "thisEnclosingJoinPointStaticPart", "declare", "parents", "warning", "error", "soft", "precedence", "thisAspectInstance"] as Any])

    lang.name = "AspectJ"
    lang.keywords = keywords1
    lang.illegal = .regex("<\\/|#")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\/\\*\\*")
            mode.end = .regex("\\*\\/")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\w+@")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("doctag")
                    mode.begin = .regex("@[A-Za-z]+")
                    return mode
                }()),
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
            mode.relevance = 0
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.beginKeywords = "aspect"
            mode.end = .regex("[{;=]")
            mode.excludeEnd = true
            mode.illegal = .regex("[\\:;\"\\[\\]]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "extends implements pertypewithin perthis pertarget percflowbelow percflow issingleton"
                    return mode
                }()),
                .mode(mode6),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\([^\\)]*")
                    mode.end = .regex("[)]+")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["false", "synchronized", "int", "abstract", "float", "private", "char", "boolean", "static", "null", "if", "const", "for", "true", "while", "long", "throw", "strictfp", "finally", "protected", "import", "native", "final", "return", "void", "enum", "else", "extends", "implements", "break", "transient", "new", "catch", "instanceof", "byte", "super", "volatile", "case", "assert", "short", "package", "default", "double", "public", "try", "this", "switch", "continue", "throws", "privileged", "aspectOf", "adviceexecution", "proceed", "cflowbelow", "cflow", "initialization", "preinitialization", "staticinitialization", "withincode", "target", "within", "execution", "getWithinTypeName", "handler", "thisJoinPoint", "thisJoinPointStaticPart", "thisEnclosingJoinPointStaticPart", "declare", "parents", "warning", "error", "soft", "precedence", "thisAspectInstance", "get", "set", "args", "call"] as Any])
                    mode.excludeEnd = false
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.beginKeywords = "class interface"
            mode.end = .regex("[{;=]")
            mode.excludeEnd = true
            mode.relevance = 0
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "class interface" as Any])
            mode.illegal = .regex("[\\:\"\\[\\]]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "extends implements"
                    return mode
                }()),
                .mode(mode6),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "pointcut after before around throwing returning"
            mode.end = .regex("[)]")
            mode.excludeEnd = false
            mode.illegal = .regex("[\"\\[\\]]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[a-zA-Z_]\\w*\\s*\\(")
                    mode.returnBegin = true
                    mode.contains = [
                        .mode(mode6),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[\\:]")
            mode.returnBegin = true
            mode.end = .regex("[{;]")
            mode.relevance = 0
            mode.excludeEnd = false
            mode.keywords = keywords1
            mode.illegal = .regex("[\"\\[\\]]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[a-zA-Z_]\\w*\\s*\\(")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["false", "synchronized", "int", "abstract", "float", "private", "char", "boolean", "static", "null", "if", "const", "for", "true", "while", "long", "throw", "strictfp", "finally", "protected", "import", "native", "final", "return", "void", "enum", "else", "extends", "implements", "break", "transient", "new", "catch", "instanceof", "byte", "super", "volatile", "case", "assert", "short", "package", "default", "double", "public", "try", "this", "switch", "continue", "throws", "privileged", "aspectOf", "adviceexecution", "proceed", "cflowbelow", "cflow", "initialization", "preinitialization", "staticinitialization", "withincode", "target", "within", "execution", "getWithinTypeName", "handler", "thisJoinPoint", "thisJoinPointStaticPart", "thisEnclosingJoinPointStaticPart", "declare", "parents", "warning", "error", "soft", "precedence", "thisAspectInstance", "get", "set", "args", "call"] as Any])
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode5),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "new throw"
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.begin = .regex("\\w+ +\\w+(\\.\\w+)?\\s*\\([^\\)]*\\)\\s*((throws)[\\w\\s,]+)?[\\{;]")
            mode.returnBegin = true
            mode.end = .regex("[{;=]")
            mode.keywords = keywords1
            mode.excludeEnd = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[a-zA-Z_]\\w*\\s*\\(")
                    mode.returnBegin = true
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode6),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.relevance = 0
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode3),
                        .mode(mode5),
                        .mode(mode7),
                        .mode(mode2),
                    ]
                    return mode
                }()),
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode(mode7),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("@[A-Za-z]+")
            return mode
        }()),
    ]

    mode1.scope = .single("comment")
    mode1.begin = .regex("//")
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

    mode2.scope = .single("comment")
    mode2.begin = .regex("/\\*")
    mode2.end = .regex("\\*/")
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

    mode3.scope = .single("string")
    mode3.begin = .regex("'")
    mode3.end = .regex("'")
    mode3.illegal = .regex("\\n")
    mode3.contains = [
        .mode(mode4),
    ]

    mode4.begin = .regex("\\\\[\\s\\S]")
    mode4.relevance = 0

    mode5.scope = .single("string")
    mode5.begin = .regex("\"")
    mode5.end = .regex("\"")
    mode5.illegal = .regex("\\n")
    mode5.contains = [
        .mode(mode4),
    ]

    mode6.scope = .single("title")
    mode6.begin = .regex("[a-zA-Z_]\\w*")
    mode6.relevance = 0

    mode7.scope = .single("number")
    mode7.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode7.relevance = 0

    return lang
}

/// Register aspectj language
public extension HighlightJS {
    func registerAspectj() {
        registerLanguage("aspectj", definition: aspectjLanguage)
    }
}
