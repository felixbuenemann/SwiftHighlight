// Auto-generated from highlight.js
// Language: leaf

import Foundation

/// leaf language definition
public func leafLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()

    lang.name = "Leaf"
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("#+"), .regex("([A-Za-z_][A-Za-z_0-9]*)?"), .regex("(?=\\()")])
            mode.scope = .multi([1: "punctuation", 2: "keyword"])
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.match = .regex("\\:")
                        mode.scope = .single("punctuation")
                        return mode
                    }()),
                ]
                return mode
            }()
            mode.contains = [
                .mode(mode1),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("#+"), .regex("([A-Za-z_][A-Za-z_0-9]*)?"), .regex(":?")])
            mode.scope = .multi([1: "punctuation", 2: "keyword", 3: "punctuation"])
            return mode
        }()),
    ]

    mode1.scope = .single("params")
    mode1.begin = .regex("\\(")
    mode1.end = .regex("\\)(?=\\:?)")
    mode1.endsParent = true
    mode1.relevance = 7
    mode1.contains = [
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("([A-Za-z_][A-Za-z_0-9]*)?"), .regex("(?=\\()")])
            mode.scope = .multi([1: "keyword"])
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
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.match = .regex("\\b(?:true|false|in)\\b")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.match = .regex("[A-Za-z_][A-Za-z_0-9]*")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("operator")
            mode.match = .regex("\\+|\\-|\\*|\\/|\\%|\\=\\=|\\=|\\!|\\>|\\<|\\&\\&|\\|\\|")
            return mode
        }()),
    ]

    return lang
}

/// Register leaf language
public extension HighlightJS {
    func registerLeaf() {
        registerLanguage("leaf", definition: leafLanguage)
    }
}
