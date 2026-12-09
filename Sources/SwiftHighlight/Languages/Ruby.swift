// Auto-generated from highlight.js
// Language: ruby

import Foundation

/// ruby language definition
public func rubyLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()
    let mode9 = Mode()
    let mode10 = Mode()
    let mode11 = Mode()
    let mode12 = Mode()
    let mode13 = Mode()
    let mode14 = Mode()
    let mode15 = Mode()
    let mode16 = Mode()
    let mode17 = Mode()
    let mode18 = Mode()
    let mode19 = Mode()
    let mode20 = Mode()
    let mode21 = Mode()
    let mode22 = Mode()
    let mode23 = Mode()
    let mode24 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "variable.constant": ["__FILE__", "__LINE__", "__ENCODING__"] as Any, "variable.language": ["self", "super"] as Any, "keyword": ["alias", "and", "begin", "BEGIN", "break", "case", "class", "defined", "do", "else", "elsif", "end", "END", "ensure", "for", "if", "in", "module", "next", "not", "or", "redo", "require", "rescue", "retry", "return", "then", "undef", "unless", "until", "when", "while", "yield", "include", "extend", "prepend", "public", "private", "protected", "raise", "throw"] as Any, "built_in": ["proc", "lambda", "attr_accessor", "attr_reader", "attr_writer", "define_method", "private_constant", "module_function"] as Any, "literal": ["true", "false", "nil"] as Any])

    lang.name = "Ruby"
    lang.aliases = ["rb", "gemspec", "podspec", "thor", "irb"]
    lang.keywords = keywords1
    lang.illegal = .regex("\\/\\*")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#![ ]*\\/.*\\bruby\\b.*")
            mode.end = .regex("$")
            mode.relevance = 0
            mode.onBegin = GrammarCallbacks.shebang
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^[^\\S\\r\\n\\u2028\\u2029]*=>")
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("$")
                mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "literal": ["true", "false", "nil"] as Any])
                mode.contains = [
                    .mode(mode1),
                    .mode(mode4),
                    .mode(mode5),
                    .mode(mode6),
                    .mode(mode7),
                    .mode(mode8),
                    .mode(mode9),
                    .mode(mode10),
                    .mode(mode13),
                    .mode(mode14),
                    .mode(mode15),
                    .mode(mode16),
                    .mode(mode17),
                    .mode(mode18),
                    .mode(mode19),
                    .mode(mode20),
                    .mode(mode21),
                    .mode(mode23),
                    .mode(mode24),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta.prompt")
            mode.begin = .regex("^([>?]>|[\\w#]+\\(\\w+\\):\\d+:\\d+[>*]|(\\w+-)?\\d+\\.\\d+\\.\\d+(p\\d+)?[^\\d][^>]+>)(?=[ ])")
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("$")
                mode.keywords = keywords1
                mode.contains = [
                    .mode(mode1),
                    .mode(mode4),
                    .mode(mode5),
                    .mode(mode6),
                    .mode(mode7),
                    .mode(mode8),
                    .mode(mode9),
                    .mode(mode10),
                    .mode(mode13),
                    .mode(mode14),
                    .mode(mode15),
                    .mode(mode16),
                    .mode(mode17),
                    .mode(mode18),
                    .mode(mode19),
                    .mode(mode20),
                    .mode(mode21),
                    .mode(mode23),
                    .mode(mode24),
                ]
                return mode
            }()
            return mode
        }()),
        .mode(mode20),
        .mode(mode21),
        .mode(mode23),
        .mode(mode24),
        .mode(mode1),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
        .mode(mode18),
        .mode(mode19),
        .mode(mode20),
        .mode(mode21),
        .mode(mode23),
        .mode(mode24),
    ]

    mode1.scope = .single("string")
    mode1.contains = [
        .mode(mode2),
        .mode(mode3),
    ]
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("`")
            mode.end = .regex("`")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[qQwWx]?\\(")
            mode.end = .regex("\\)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[qQwWx]?\\[")
            mode.end = .regex("\\]")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[qQwWx]?\\{")
            mode.end = .regex("\\}")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[qQwWx]?<")
            mode.end = .regex(">")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[qQwWx]?\\/")
            mode.end = .regex("\\/")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[qQwWx]?%")
            mode.end = .regex("%")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[qQwWx]?-")
            mode.end = .regex("-")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[qQwWx]?\\|")
            mode.end = .regex("\\|")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\B\\?(\\\\\\d{1,3})")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\B\\?(\\\\x[A-Fa-f0-9]{1,2})")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\B\\?(\\\\u\\{?[A-Fa-f0-9]{1,6}\\}?)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\B\\?(\\\\M-\\\\C-|\\\\M-\\\\c|\\\\c\\\\M-|\\\\M-|\\\\C-\\\\M-)[\\x20-\\x7e]")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\B\\?\\\\(c|C-)[\\x20-\\x7e]")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\B\\?\\\\?\\S")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("<<[-~]?'?(?=(\\w+)(?=\\W)[^\\n]*\\n(?:[^\\n]*\\n)*?\\s*\\1\\b)")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("(\\w+)")
                    mode.end = .regex("(\\w+)")
                    mode.contains = [
                        .mode(mode2),
                        .mode(mode3),
                    ]
                    mode.onBegin = GrammarCallbacks.captureDelimiter
                    mode.onEnd = GrammarCallbacks.matchDelimiter
                    return mode
                }()),
            ]
            return mode
        }(),
    ]

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    mode3.scope = .single("subst")
    mode3.begin = .regex("#\\{")
    mode3.end = .regex("\\}")
    mode3.keywords = keywords1
    mode3.contains = [
        .mode(mode1),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
        .mode(mode18),
        .mode(mode19),
        .mode(mode20),
        .mode(mode21),
        .mode(mode23),
        .mode(mode24),
    ]

    mode4.variants = [
        {
            let mode = Mode()
            mode.match = .array([.regex("class\\s+"), .regex("(?:\\b([A-Z]+[a-z0-9]+)+|\\b([A-Z]+[a-z0-9]+)+[A-Z]+)(::\\w+)*"), .regex("\\s+<\\s+"), .regex("(?:\\b([A-Z]+[a-z0-9]+)+|\\b([A-Z]+[a-z0-9]+)+[A-Z]+)(::\\w+)*")])
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .array([.regex("\\b(class|module)\\s+"), .regex("(?:\\b([A-Z]+[a-z0-9]+)+|\\b([A-Z]+[a-z0-9]+)+[A-Z]+)(::\\w+)*")])
            return mode
        }(),
    ]
    mode4.scope = .multi([2: "title.class", 4: "title.class.inherited"])
    mode4.keywords = keywords1

    mode5.match = .array([.regex("(include|extend)\\s+"), .regex("(?:\\b([A-Z]+[a-z0-9]+)+|\\b([A-Z]+[a-z0-9]+)+[A-Z]+)(::\\w+)*")])
    mode5.scope = .multi([2: "title.class"])
    mode5.keywords = keywords1

    mode6.relevance = 0
    mode6.match = .array([.regex("(?:\\b([A-Z]+[a-z0-9]+)+|\\b([A-Z]+[a-z0-9]+)+[A-Z]+)(::\\w+)*"), .regex("\\.new[. (]")])
    mode6.scope = .multi([1: "title.class"])

    mode7.relevance = 0
    mode7.match = .regex("\\b[A-Z][A-Z_0-9]+\\b")
    mode7.scope = .single("variable.constant")

    mode8.relevance = 0
    mode8.match = .regex("(?:\\b([A-Z]+[a-z0-9]+)+|\\b([A-Z]+[a-z0-9]+)+[A-Z]+)")
    mode8.scope = .single("title.class")

    mode9.match = .array([.regex("def"), .regex("\\s+"), .regex("([a-zA-Z_]\\w*[!?=]?|[-+~]@|<<|>>|=~|===?|<=>|[<>]=?|\\*\\*|[-/+%^&*~`|]|\\[\\]=?)")])
    mode9.scope = .multi([1: "keyword", 3: "title.function"])
    mode9.contains = [
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("\\(\\)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("(?=\\))")
                    mode.excludeBegin = true
                    mode.endsParent = true
                    mode.keywords = keywords1
                    return mode
                }(),
            ]
            mode.contains = [
                .mode(mode1),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
                .mode(mode8),
                .mode(mode9),
                .mode(mode10),
                .mode(mode13),
                .mode(mode14),
                .mode(mode15),
                .mode(mode16),
                .mode(mode17),
                .mode(mode18),
                .mode(mode19),
                .mode(mode20),
                .mode(mode21),
                .mode(mode23),
                .mode(mode24),
            ]
            return mode
        }()),
    ]

    mode10.scope = .single("regexp")
    mode10.contains = [
        .mode(mode2),
        .mode(mode3),
        .mode(mode11),
        .mode(mode12),
    ]
    mode10.illegal = .regex("\\n")
    mode10.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("%r\\{")
            mode.end = .regex("\\}[a-z]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%r\\(")
            mode.end = .regex("\\)[a-z]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%r!")
            mode.end = .regex("![a-z]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%r\\[")
            mode.end = .regex("\\][a-z]*")
            return mode
        }(),
    ]

    mode11.begin = .regex("\\[")
    mode11.end = .regex("\\]")
    mode11.contains = [
        .mode(mode2),
    ]

    mode12.begin = .regex("\\{")
    mode12.end = .regex("\\}")
    mode12.contains = [
        .selfReference,
        .mode(mode2),
        .mode(mode3),
    ]

    mode13.begin = .regex("::")

    mode14.scope = .single("symbol")
    mode14.begin = .regex("[a-zA-Z_]\\w*(!|\\?)?:(?!:)")
    mode14.relevance = 0

    mode15.scope = .single("symbol")
    mode15.begin = .regex(":(?!\\s)")
    mode15.contains = [
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.begin = .regex("([a-zA-Z_]\\w*[!?=]?|[-+~]@|<<|>>|=~|===?|<=>|[<>]=?|\\*\\*|[-/+%^&*~`|]|\\[\\]=?)")
            return mode
        }()),
    ]
    mode15.relevance = 0

    mode16.scope = .single("number")
    mode16.relevance = 0
    mode16.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\b([1-9](_?[0-9])*|0)(\\.([0-9](_?[0-9])*))?([eE][+-]?([0-9](_?[0-9])*)|r)?i?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[dD][0-9](_?[0-9])*r?i?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[bB][0-1](_?[0-1])*r?i?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[oO][0-7](_?[0-7])*r?i?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[xX][0-9a-fA-F](_?[0-9a-fA-F])*r?i?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0(_?[0-7])+r?i?\\b")
            return mode
        }(),
    ]

    mode17.scope = .single("variable")
    mode17.begin = .regex("(\\$\\W)|((\\$|@@?)(\\w+))(?=[^@$?])(?![A-Za-z])(?![@$?'])")

    mode18.scope = .single("params")
    mode18.begin = .regex("\\|(?!=)")
    mode18.end = .regex("\\|")
    mode18.excludeBegin = true
    mode18.excludeEnd = true
    mode18.relevance = 0
    mode18.keywords = keywords1

    mode19.begin = .regex("(!|!=|!==|%|%=|&|&&|&=|\\*|\\*=|\\+|\\+=|,|-|-=|/=|/|:|;|<<|<<=|<=|<|===|==|=|>>>=|>>=|>=|>>>|>>|>|\\?|\\[|\\{|\\(|\\^|\\^=|\\||\\|=|\\|\\||~|unless)\\s*")
    mode19.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "unless" as Any])
    mode19.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("regexp")
            mode.contains = [
                .mode(mode2),
                .mode(mode3),
                .mode(mode11),
                .mode(mode12),
            ]
            mode.illegal = .regex("\\n")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("/")
                    mode.end = .regex("/[a-z]*")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode20),
        .mode(mode21),
        .mode(mode23),
        .mode(mode24),
    ]
    mode19.relevance = 0

    mode20.begin = .regex("#<")
    mode20.end = .regex(">")

    mode21.scope = .single("comment")
    mode21.begin = .regex("#")
    mode21.end = .regex("$")
    mode21.contains = [
        .mode(mode22),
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

    mode22.scope = .single("doctag")
    mode22.begin = .regex("@[A-Za-z]+")

    mode23.scope = .single("comment")
    mode23.begin = .regex("^=begin")
    mode23.end = .regex("^=end")
    mode23.contains = [
        .mode(mode22),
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
    mode23.relevance = 10

    mode24.scope = .single("comment")
    mode24.begin = .regex("^__END__")
    mode24.end = .regex("\\b\\B")
    mode24.contains = [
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

/// Register ruby language
public extension HighlightJS {
    func registerRuby() {
        registerLanguage("ruby", definition: rubyLanguage)
    }
}
