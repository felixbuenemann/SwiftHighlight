// Auto-generated from highlight.js
// Language: scilab

import Foundation

/// scilab language definition
public func scilabLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()

    lang.name = "Scilab"
    lang.aliases = ["sci"]
    lang.keywords = .grouped(["$pattern": "%?\\w+" as Any, "keyword": "abort break case clear catch continue do elseif else endfunction end for function global if pause return resume select try then while" as Any, "literal": "%f %F %t %T %pi %eps %inf %nan %e %i %z %s" as Any, "built_in": "abs and acos asin atan ceil cd chdir clearglobal cosh cos cumprod deff disp error exec execstr exists exp eye gettext floor fprintf fread fsolve imag isdef isempty isinfisnan isvector lasterror length load linspace list listfiles log10 log2 log max min msprintf mclose mopen ones or pathconvert poly printf prod pwd rand real round sinh sin size gsort sprintf sqrt strcat strcmps tring sum system tanh tan type typename warning zeros matrix" as Any])
    lang.illegal = .regex("(\"|#|/\\*|\\s+/\\w+)")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.beginKeywords = "function"
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-zA-Z_]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z_][a-zA-Z_0-9]*[\\.']+")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\[")
            mode.end = .regex("\\][\\.']*")
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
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
        .mode(mode1),
        .mode(mode2),
    ]

    mode1.scope = .single("number")
    mode1.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode1.relevance = 0

    mode2.scope = .single("string")
    mode2.begin = .regex("'|\"")
    mode2.end = .regex("'|\"")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("''")
            return mode
        }()),
    ]

    return lang
}

/// Register scilab language
public extension HighlightJS {
    func registerScilab() {
        registerLanguage("scilab", definition: scilabLanguage)
    }
}
