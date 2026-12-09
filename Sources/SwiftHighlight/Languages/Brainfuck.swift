// Auto-generated from highlight.js
// Language: brainfuck

import Foundation

/// brainfuck language definition
public func brainfuckLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()

    lang.name = "Brainfuck"
    lang.aliases = ["bf"]
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("[^\\[\\]\\.,\\+\\-<> \\r\\n]")
            mode.end = .regex("[\\[\\]\\.,\\+\\-<> \\r\\n]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.match = .regex("[ ]+[^\\[\\]\\.,\\+\\-<> \\r\\n]")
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
            mode.returnEnd = true
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("[\\[\\]]")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("[\\.,]")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(?=\\+\\+|--)")
            mode.contains = [
                .mode(mode1),
            ]
            return mode
        }()),
        .mode(mode1),
    ]

    mode1.scope = .single("literal")
    mode1.begin = .regex("[+-]+")
    mode1.relevance = 0

    return lang
}

/// Register brainfuck language
public extension HighlightJS {
    func registerBrainfuck() {
        registerLanguage("brainfuck", definition: brainfuckLanguage)
    }
}
