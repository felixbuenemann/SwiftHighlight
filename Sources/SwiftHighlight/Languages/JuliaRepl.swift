// Auto-generated from highlight.js
// Language: julia-repl

import Foundation

/// julia-repl language definition
public func julia_replLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "Julia REPL"
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta.prompt")
            mode.begin = .regex("^julia>")
            mode.relevance = 10
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("^(?![ ]{6})")
                mode.subLanguage = .single("julia")
                return mode
            }()
            return mode
        }()),
    ]
    lang.aliases = ["jldoctest"]

    return lang
}

/// Register julia-repl language
public extension HighlightJS {
    func registerJuliaRepl() {
        registerLanguage("julia-repl", definition: julia_replLanguage)
    }
}
