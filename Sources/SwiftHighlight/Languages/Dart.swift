// Auto-generated from highlight.js
// Language: dart

import Foundation

/// dart language definition
public func dartLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()

    lang.name = "Dart"
    lang.keywords = .grouped(["$pattern": "[A-Za-z][A-Za-z0-9_]*\\??" as Any, "keyword": ["abstract", "as", "assert", "async", "await", "base", "break", "case", "catch", "class", "const", "continue", "covariant", "default", "deferred", "do", "else", "enum", "export", "extends", "extension", "external", "factory", "false", "final", "finally", "for", "get", "hide", "if", "implements", "import", "in", "interface", "is", "late", "library", "mixin", "new", "null", "on", "operator", "part", "required", "rethrow", "return", "sealed", "set", "show", "static", "super", "switch", "sync", "this", "throw", "true", "try", "typedef", "var", "void", "when", "while", "with", "yield"] as Any, "built_in": ["Comparable", "DateTime", "Duration", "Function", "Iterable", "Iterator", "List", "Map", "Match", "Object", "Pattern", "RegExp", "Set", "Stopwatch", "String", "StringBuffer", "StringSink", "Symbol", "Type", "Uri", "bool", "double", "int", "num", "Element", "ElementList", "Comparable?", "DateTime?", "Duration?", "Function?", "Iterable?", "Iterator?", "List?", "Map?", "Match?", "Object?", "Pattern?", "RegExp?", "Set?", "Stopwatch?", "String?", "StringBuffer?", "StringSink?", "Symbol?", "Type?", "Uri?", "bool?", "double?", "int?", "num?", "Element?", "ElementList?", "Never", "Null", "dynamic", "print", "document", "querySelector", "querySelectorAll", "window"] as Any])
    lang.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\/\\*\\*(?!\\/)")
            mode.end = .regex("\\*\\/")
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
            mode.subLanguage = .single("markdown")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("\\/{3,} ?")
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.subLanguage = .single("markdown")
                    mode.begin = .regex(".")
                    mode.end = .regex("$")
                    mode.relevance = 0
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
            mode.scope = .single("class")
            mode.beginKeywords = "class interface"
            mode.end = .regex("\\{")
            mode.excludeEnd = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "extends implements"
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-zA-Z_]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\b_?(?:(?:[A-Z]+[a-z0-9]+)+|(?:[A-Z]+[a-z0-9]+)+[A-Z]+)(?![A-Za-z0-9_])")
            mode.scope = .single("title.class")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\b(?!(?:assert|catch|for|if|switch|while)\\b)[a-z_][A-Za-z0-9_]*(?=\\()")
            mode.scope = .single("title.function")
            return mode
        }()),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.match = .regex("@[A-Za-z_$][A-Za-z0-9_$]*(?:\\.[A-Za-z_$][A-Za-z0-9_$]*){0,2}")
            return mode
        }()),
    ]

    mode1.scope = .single("string")
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("r'''")
            mode.end = .regex("'''")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("r\"\"\"")
            mode.end = .regex("\"\"\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("r'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("r\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'''")
            mode.end = .regex("'''")
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
            ]
            return mode
        }(),
    ]

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    mode3.scope = .single("subst")
    mode3.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$[A-Za-z0-9_]+")
            return mode
        }(),
    ]

    mode4.scope = .single("subst")
    mode4.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\{")
            mode.end = .regex("\\}")
            return mode
        }(),
    ]
    mode4.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "true false null this is new super" as Any])
    mode4.contains = [
        .mode(mode5),
        .mode(mode1),
    ]

    mode5.scope = .single("number")
    mode5.relevance = 0
    mode5.variants = [
        {
            let mode = Mode()
            mode.match = .regex("\\b[0-9][0-9_]*(\\.[0-9][0-9_]*)?([eE][+-]?[0-9][0-9_]*)?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\b0[xX][0-9A-Fa-f][0-9A-Fa-f_]*\\b")
            return mode
        }(),
    ]

    return lang
}

/// Register dart language
public extension HighlightJS {
    func registerDart() {
        registerLanguage("dart", definition: dartLanguage)
    }
}
