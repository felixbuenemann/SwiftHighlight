// Auto-generated from highlight.js
// Language: python

import Foundation

/// python language definition
public func pythonLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z]\\w+|__\\w+__" as Any, "keyword": ["and", "as", "assert", "async", "await", "break", "case", "class", "continue", "def", "del", "elif", "else", "except", "finally", "for", "from", "global", "if", "import", "in", "is", "lambda", "lazy", "match", "nonlocal|10", "not", "or", "pass", "raise", "return", "try", "while", "with", "yield"] as Any, "built_in": ["__import__", "abs", "aiter", "all", "anext", "any", "ascii", "bin", "bool", "breakpoint", "bytearray", "bytes", "callable", "chr", "classmethod", "compile", "complex", "delattr", "dict", "dir", "divmod", "enumerate", "eval", "exec", "filter", "float", "format", "frozendict", "frozenset", "getattr", "globals", "hasattr", "hash", "help", "hex", "id", "input", "int", "isinstance", "issubclass", "iter", "len", "list", "locals", "map", "max", "memoryview", "min", "next", "object", "oct", "open", "ord", "pow", "print", "property", "range", "repr", "reversed", "round", "sentinel", "set", "setattr", "slice", "sorted", "staticmethod", "str", "sum", "super", "tuple", "type", "vars", "zip"] as Any, "literal": ["__debug__", "Ellipsis", "False", "None", "NotImplemented", "True"] as Any, "type": ["Any", "Callable", "Coroutine", "Dict", "List", "Literal", "Generic", "Optional", "Sequence", "Set", "Tuple", "Type", "Union"] as Any])

    lang.name = "Python"
    lang.aliases = ["py", "gyp", "ipython"]
    lang.unicodeRegex = true
    lang.keywords = keywords1
    lang.illegal = .regex("(<\\/|\\?)|=>")
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable.language")
            mode.match = .regex("\\bself\\b")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "if"
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\bor\\b")
            mode.scope = .single("keyword")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "from import"
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "from import as" as Any])
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\."), .regex("[\\p{XID_Start}_]\\p{XID_Continue}*"), .regex("(?=\\s*\\()")])
            mode.scope = .multi([2: "title.function.invoke"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\."), .regex("[\\p{XID_Start}_]\\p{XID_Continue}*"), .regex("(?!\\s*[\\(\\[])")])
            mode.scope = .multi([2: "property"])
            return mode
        }()),
        .mode(mode4),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("(?=# type:)")
            mode.end = .regex("$")
            mode.keywords = keywords1
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("# type:")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("#")
                    mode.end = .regex("\\b\\B")
                    mode.endsWithParent = true
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\bdef"), .regex("\\s+"), .regex("[\\p{XID_Start}_]\\p{XID_Continue}*")])
            mode.scope = .multi([1: "keyword", 3: "title.function"])
            mode.contains = [
                .mode(mode8),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .array([.regex("\\bclass"), .regex("\\s+"), .regex("[\\p{XID_Start}_]\\p{XID_Continue}*"), .regex("\\s*"), .regex("\\(\\s*"), .regex("[\\p{XID_Start}_]\\p{XID_Continue}*"), .regex("\\s*\\)")])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("\\bclass"), .regex("\\s+"), .regex("[\\p{XID_Start}_]\\p{XID_Continue}*")])
                    return mode
                }(),
            ]
            mode.scope = .multi([1: "keyword", 3: "title.class", 6: "title.class.inherited"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^[\\t ]*@")
            mode.end = .regex("(?=#)|$")
            mode.contains = [
                .mode(mode2),
                .mode(mode8),
                .mode(mode4),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("meta")
    mode1.begin = .regex("^(>>>|\\.\\.\\.) ")

    mode2.scope = .single("number")
    mode2.relevance = 0
    mode2.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("(\\b([0-9](_?[0-9])*)|((\\b([0-9](_?[0-9])*))?\\.([0-9](_?[0-9])*)|\\b([0-9](_?[0-9])*)\\.))[eE][+-]?([0-9](_?[0-9])*)[jJ]?(?=\\b|and|as|assert|async|await|break|case|class|continue|def|del|elif|else|except|finally|for|from|global|if|import|in|is|lambda|lazy|match|nonlocal|10|not|or|pass|raise|return|try|while|with|yield)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("((\\b([0-9](_?[0-9])*))?\\.([0-9](_?[0-9])*)|\\b([0-9](_?[0-9])*)\\.)[jJ]?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b([1-9](_?[0-9])*|0+(_?0)*)[lLjJ]?(?=\\b|and|as|assert|async|await|break|case|class|continue|def|del|elif|else|except|finally|for|from|global|if|import|in|is|lambda|lazy|match|nonlocal|10|not|or|pass|raise|return|try|while|with|yield)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[bB](_?[01])+[lL]?(?=\\b|and|as|assert|async|await|break|case|class|continue|def|del|elif|else|except|finally|for|from|global|if|import|in|is|lambda|lazy|match|nonlocal|10|not|or|pass|raise|return|try|while|with|yield)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[oO](_?[0-7])+[lL]?(?=\\b|and|as|assert|async|await|break|case|class|continue|def|del|elif|else|except|finally|for|from|global|if|import|in|is|lambda|lazy|match|nonlocal|10|not|or|pass|raise|return|try|while|with|yield)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[xX](_?[0-9a-fA-F])+[lL]?(?=\\b|and|as|assert|async|await|break|case|class|continue|def|del|elif|else|except|finally|for|from|global|if|import|in|is|lambda|lazy|match|nonlocal|10|not|or|pass|raise|return|try|while|with|yield)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b([0-9](_?[0-9])*)[jJ](?=\\b|and|as|assert|async|await|break|case|class|continue|def|del|elif|else|except|finally|for|from|global|if|import|in|is|lambda|lazy|match|nonlocal|10|not|or|pass|raise|return|try|while|with|yield)")
            return mode
        }(),
    ]

    mode3.scope = .single("comment")
    mode3.begin = .regex("#")
    mode3.end = .regex("$")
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

    mode4.scope = .single("string")
    mode4.contains = [
        .mode(mode5),
    ]
    mode4.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("([uU]|[bB]|[rR]|[bB][rR]|[rR][bB])?'''")
            mode.end = .regex("'''")
            mode.contains = [
                .mode(mode5),
                .mode(mode1),
            ]
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([uU]|[bB]|[rR]|[bB][rR]|[rR][bB])?\"\"\"")
            mode.end = .regex("\"\"\"")
            mode.contains = [
                .mode(mode5),
                .mode(mode1),
            ]
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([fFtT][rR]|[rR][fFtT]|[fFtT])'''")
            mode.end = .regex("'''")
            mode.contains = [
                .mode(mode5),
                .mode(mode1),
                .mode(mode6),
                .mode(mode7),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([fFtT][rR]|[rR][fFtT]|[fFtT])\"\"\"")
            mode.end = .regex("\"\"\"")
            mode.contains = [
                .mode(mode5),
                .mode(mode1),
                .mode(mode6),
                .mode(mode7),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([uU]|[rR])'")
            mode.end = .regex("'")
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([uU]|[rR])\"")
            mode.end = .regex("\"")
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([bB]|[bB][rR]|[rR][bB])'")
            mode.end = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([bB]|[bB][rR]|[rR][bB])\"")
            mode.end = .regex("\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([fFtT][rR]|[rR][fFtT]|[fFtT])'")
            mode.end = .regex("'")
            mode.contains = [
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([fFtT][rR]|[rR][fFtT]|[fFtT])\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode5),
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
                .mode(mode5),
            ]
            return mode
        }(),
    ]

    mode5.begin = .regex("\\\\[\\s\\S]")
    mode5.relevance = 0

    mode6.begin = .regex("\\{\\{")
    mode6.relevance = 0

    mode7.scope = .single("subst")
    mode7.begin = .regex("\\{")
    mode7.end = .regex("\\}")
    mode7.keywords = keywords1
    mode7.illegal = .regex("#")
    mode7.contains = [
        .mode(mode4),
        .mode(mode2),
        .mode(mode1),
    ]

    mode8.scope = .single("params")
    mode8.variants = [
        {
            let mode = Mode()
            mode.scope = .single("")
            mode.begin = .regex("\\(\\s*\\)")
            mode.skip = true
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.excludeBegin = true
            mode.excludeEnd = true
            mode.keywords = keywords1
            mode.contains = [
                .selfReference,
                .mode(mode1),
                .mode(mode2),
                .mode(mode4),
                .mode(mode3),
            ]
            return mode
        }(),
    ]

    return lang
}

/// Register python language
public extension HighlightJS {
    func registerPython() {
        registerLanguage("python", definition: pythonLanguage)
    }
}
