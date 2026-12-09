// Auto-generated from highlight.js
// Language: haskell

import Foundation

/// haskell language definition
public func haskellLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()

    lang.name = "Haskell"
    lang.aliases = ["hs"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "let in if then else case of where do module import hiding qualified type data newtype deriving class instance as default infix infixl infixr foreign export ccall stdcall cplusplus jvm dotnet safe unsafe family forall mdo proc rec" as Any])
    lang.unicodeRegex = true
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.beginKeywords = "module"
            mode.end = .regex("where")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "module where" as Any])
            mode.contains = [
                .mode(mode1),
                .mode(mode6),
            ]
            mode.illegal = .regex("\\W\\.|;")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\bimport\\b")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "import qualified as hiding" as Any])
            mode.contains = [
                .mode(mode1),
                .mode(mode6),
            ]
            mode.illegal = .regex("\\W\\.|;")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.begin = .regex("^(\\s*)?(class|instance)\\b")
            mode.end = .regex("where")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "class family instance where" as Any])
            mode.contains = [
                .mode(mode7),
                .mode(mode1),
                .mode(mode6),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.begin = .regex("\\b(data|(new)?type)\\b")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "data family type newtype deriving where" as Any])
            mode.contains = [
                .mode(mode2),
                .mode(mode7),
                .mode(mode1),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\{")
                    mode.end = .regex("\\}")
                    mode.contains = [
                        .mode(mode2),
                        .mode(mode3),
                        .mode(mode4),
                        .mode(mode5),
                        .mode(mode6),
                    ]
                    return mode
                }()),
                .mode(mode6),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "default"
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode7),
                .mode(mode1),
                .mode(mode6),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "infix infixl infixr"
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("number")
                    mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode6),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\bforeign\\b")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "foreign import export ccall stdcall cplusplus jvm dotnet safe unsafe" as Any])
            mode.contains = [
                .mode(mode7),
                .mode(mode8),
                .mode(mode6),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("#!\\/usr\\/bin\\/env runhaskell")
            mode.end = .regex("$")
            return mode
        }()),
        .mode(mode2),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'(?=\\\\?.')")
            mode.end = .regex("'")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.match = .regex("\\\\.")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode(mode8),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.relevance = 0
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\b(([0-9]_*)+)(\\.(([0-9]_*)+))?([eE][+-]?(([0-9]_*)+))?\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b0[xX]_*(([0-9a-fA-F]_*)+)(\\.(([0-9a-fA-F]_*)+))?([pP][+-]?(([0-9]_*)+))?\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b0[oO](([0-7]_*)+)\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("\\b0[bB](([01]_*)+)\\b")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode7),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("^[_a-z][\\w']*")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(?!-)([!#$%&*+.\\/<=>?@\\\\^~-]|(?!([(),;\\[\\]`|{}]|[_:\"']))(\\p{S}|\\p{P}))--+|--+(?!-)([!#$%&*+.\\/<=>?@\\\\^~-]|(?!([(),;\\[\\]`|{}]|[_:\"']))(\\p{S}|\\p{P}))")
            return mode
        }()),
        .mode(mode6),
        .mode({
            let mode = Mode()
            mode.begin = .regex("->|<-")
            return mode
        }()),
    ]

    mode1.begin = .regex("\\(")
    mode1.end = .regex("\\)")
    mode1.illegal = .regex("\"")
    mode1.contains = [
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
    ]

    mode2.scope = .single("meta")
    mode2.begin = .regex("\\{-#")
    mode2.end = .regex("#-\\}")

    mode3.scope = .single("meta")
    mode3.begin = .regex("^#")
    mode3.end = .regex("$")

    mode4.scope = .single("type")
    mode4.begin = .regex("\\b[A-Z][\\w]*(\\((\\.\\.|,|\\w+)\\))?")

    mode5.scope = .single("title")
    mode5.begin = .regex("[_a-z][\\w']*")
    mode5.relevance = 0

    mode6.variants = [
        {
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("--+")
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
            mode.begin = .regex("\\{-")
            mode.end = .regex("-\\}")
            mode.contains = [
                .selfReference,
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
    ]

    mode7.scope = .single("type")
    mode7.begin = .regex("\\b[A-Z][\\w']*")
    mode7.relevance = 0

    mode8.scope = .single("string")
    mode8.begin = .regex("\"")
    mode8.end = .regex("\"")
    mode8.illegal = .regex("\\n")
    mode8.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]

    return lang
}

/// Register haskell language
public extension HighlightJS {
    func registerHaskell() {
        registerLanguage("haskell", definition: haskellLanguage)
    }
}
