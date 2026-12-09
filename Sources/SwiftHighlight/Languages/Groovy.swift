// Auto-generated from highlight.js
// Language: groovy

import Foundation

/// groovy language definition
public func groovyLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()

    lang.name = "Groovy"
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "variable.language": "this super" as Any, "literal": "true false null" as Any, "type": ["byte", "short", "char", "int", "long", "boolean", "float", "double", "void"] as Any, "keyword": ["def", "as", "in", "assert", "trait", "abstract", "static", "volatile", "transient", "public", "private", "protected", "synchronized", "final", "class", "interface", "enum", "if", "else", "for", "while", "switch", "case", "break", "default", "continue", "throw", "throws", "try", "catch", "finally", "implements", "extends", "new", "import", "package", "return", "instanceof", "var"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#![ ]*\\/.*\\bgroovy\\b.*")
            mode.end = .regex("$")
            mode.relevance = 10
            mode.onBegin = GrammarCallbacks.shebang
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode(mode4),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("(class|interface|trait|enum|record|extends|implements)"), .regex("\\s+"), .regex("[a-zA-Z_]\\w*")])
            mode.scope = .multi([1: "keyword", 3: "title.class"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("@[A-Za-z]+")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attr")
            mode.begin = .regex("[A-Za-z0-9_$]+[ \t]*:")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\?")
            mode.end = .regex(":")
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
                .mode(mode4),
                .mode(mode5),
                .selfReference,
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("^[ \t]*(?=[A-Za-z0-9_$]+:)")
            mode.excludeBegin = true
            mode.end = .regex("[A-Za-z0-9_$]+:")
            mode.relevance = 0
            return mode
        }()),
    ]
    lang.illegal = .regex("#|<\\/")

    mode1.variants = [
        {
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
        }(),
        {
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
        }(),
        {
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*\\*")
            mode.end = .regex("\\*/")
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
        }(),
    ]

    mode2.scope = .single("string")
    mode2.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'''")
            mode.end = .regex("'''")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$/")
            mode.end = .regex("/\\$")
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }(),
    ]

    mode3.begin = .regex("\\\\[\\s\\S]")
    mode3.relevance = 0

    mode4.scope = .single("regexp")
    mode4.begin = .regex("~?\\/[^\\/\\n]+\\/")
    mode4.contains = [
        .mode(mode3),
    ]

    mode5.scope = .single("number")
    mode5.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("(\\b([0-9](_*[0-9])*)((\\.([0-9](_*[0-9])*))|\\.)?|(\\.([0-9](_*[0-9])*)))[eE][+-]?([0-9](_*[0-9])*)[fFdD]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b([0-9](_*[0-9])*)((\\.([0-9](_*[0-9])*))[fFdD]?\\b|\\.([fFdD]\\b)?)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(\\.([0-9](_*[0-9])*))[fFdD]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b([0-9](_*[0-9])*)[fFdD]\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[xX](([0-9a-fA-F](_*[0-9a-fA-F])*)\\.?|([0-9a-fA-F](_*[0-9a-fA-F])*)?\\.([0-9a-fA-F](_*[0-9a-fA-F])*))[pP][+-]?([0-9](_*[0-9])*)[fFdD]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b(0|[1-9](_*[0-9])*)[lL]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[xX]([0-9a-fA-F](_*[0-9a-fA-F])*)[lL]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0(_*[0-7])*[lL]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[bB][01](_*[01])*[lL]?\\b")
            return mode
        }(),
    ]
    mode5.relevance = 0

    return lang
}

/// Register groovy language
public extension HighlightJS {
    func registerGroovy() {
        registerLanguage("groovy", definition: groovyLanguage)
    }
}
