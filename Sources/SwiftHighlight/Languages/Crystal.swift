// Auto-generated from highlight.js
// Language: crystal

import Foundation

/// crystal language definition
public func crystalLanguage(_ hljs: HighlightJS) -> Language {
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
    let mode25 = Mode()
    let mode26 = Mode()
    let mode27 = Mode()
    let mode28 = Mode()
    let mode29 = Mode()
    let mode30 = Mode()
    let mode31 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[a-zA-Z_]\\w*[!?=]?" as Any, "keyword": "abstract alias annotation as as? asm begin break case class def do else elsif end ensure enum extend for fun if include instance_sizeof is_a? lib macro module next nil? of out pointerof private protected rescue responds_to? return require select self sizeof struct super then type typeof union uninitialized unless until verbatim when while with yield __DIR__ __END_LINE__ __FILE__ __LINE__" as Any, "literal": "false nil true" as Any])

    lang.name = "Crystal"
    lang.aliases = ["cr"]
    lang.keywords = keywords1
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode5),
        .mode(mode10),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
        .mode(mode18),
        .mode(mode19),
        .mode(mode20),
        .mode(mode21),
        .mode(mode22),
        .mode(mode23),
        .mode(mode24),
        .mode(mode25),
        .mode(mode26),
        .mode(mode27),
    ]

    mode1.scope = .single("template-variable")
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\{\\{")
            mode.end = .regex("\\}\\}")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\{%")
            mode.end = .regex("%\\}")
            return mode
        }(),
    ]
    mode1.keywords = keywords1
    mode1.contains = [
        .mode(mode2),
        .mode(mode5),
        .mode(mode10),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
        .mode(mode18),
        .mode(mode19),
        .mode(mode20),
        .mode(mode21),
        .mode(mode22),
        .mode(mode23),
        .mode(mode24),
        .mode(mode25),
        .mode(mode26),
        .mode(mode27),
    ]

    mode2.scope = .single("string")
    mode2.contains = [
        .mode(mode3),
        .mode(mode4),
    ]
    mode2.variants = [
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
            mode.begin = .regex("%[Qwi]?\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode(mode28),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[Qwi]?\\[")
            mode.end = .regex("\\]")
            mode.contains = [
                .mode(mode29),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[Qwi]?\\{")
            mode.end = .regex("\\}")
            mode.contains = [
                .mode(mode30),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[Qwi]?<")
            mode.end = .regex(">")
            mode.contains = [
                .mode(mode31),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%[Qwi]?\\|")
            mode.end = .regex("\\|")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("<<-\\w+$")
            mode.end = .regex("^\\s*\\w+$")
            return mode
        }(),
    ]
    mode2.relevance = 0

    mode3.begin = .regex("\\\\[\\s\\S]")
    mode3.relevance = 0

    mode4.scope = .single("subst")
    mode4.begin = .regex("#\\{")
    mode4.end = .regex("\\}")
    mode4.keywords = keywords1
    mode4.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode5),
        .mode(mode10),
        .mode(mode15),
        .mode(mode16),
        .mode(mode17),
        .mode(mode18),
        .mode(mode19),
        .mode(mode20),
        .mode(mode21),
        .mode(mode22),
        .mode(mode23),
        .mode(mode24),
        .mode(mode25),
        .mode(mode26),
        .mode(mode27),
    ]

    mode5.scope = .single("string")
    mode5.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("%q\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode(mode6),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%q\\[")
            mode.end = .regex("\\]")
            mode.contains = [
                .mode(mode7),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%q\\{")
            mode.end = .regex("\\}")
            mode.contains = [
                .mode(mode8),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%q<")
            mode.end = .regex(">")
            mode.contains = [
                .mode(mode9),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%q\\|")
            mode.end = .regex("\\|")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("<<-'\\w+'$")
            mode.end = .regex("^\\s*\\w+$")
            return mode
        }(),
    ]
    mode5.relevance = 0

    mode6.begin = .regex("\\(")
    mode6.end = .regex("\\)")
    mode6.contains = [
        .selfReference,
    ]

    mode7.begin = .regex("\\[")
    mode7.end = .regex("\\]")
    mode7.contains = [
        .selfReference,
    ]

    mode8.begin = .regex("\\{")
    mode8.end = .regex("\\}")
    mode8.contains = [
        .selfReference,
    ]

    mode9.begin = .regex("<")
    mode9.end = .regex(">")
    mode9.contains = [
        .selfReference,
    ]

    mode10.scope = .single("regexp")
    mode10.contains = [
        .mode(mode3),
        .mode(mode4),
    ]
    mode10.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("%r\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode(mode11),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%r\\[")
            mode.end = .regex("\\]")
            mode.contains = [
                .mode(mode12),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%r\\{")
            mode.end = .regex("\\}")
            mode.contains = [
                .mode(mode13),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%r<")
            mode.end = .regex(">")
            mode.contains = [
                .mode(mode14),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("%r\\|")
            mode.end = .regex("\\|")
            return mode
        }(),
    ]
    mode10.relevance = 0

    mode11.begin = .regex("\\(")
    mode11.end = .regex("\\)")
    mode11.contains = [
        .selfReference,
    ]

    mode12.begin = .regex("\\[")
    mode12.end = .regex("\\]")
    mode12.contains = [
        .selfReference,
    ]

    mode13.begin = .regex("\\{")
    mode13.end = .regex("\\}")
    mode13.contains = [
        .selfReference,
    ]

    mode14.begin = .regex("<")
    mode14.end = .regex(">")
    mode14.contains = [
        .selfReference,
    ]

    mode15.begin = .regex("\\/\\/=?")
    mode15.relevance = 0

    mode16.begin = .regex("(?!%\\})(!|!=|!==|%|%=|&|&&|&=|\\*|\\*=|\\+|\\+=|,|-|-=|/=|/|:|;|<<|<<=|<=|<|===|==|=|>>>=|>>=|>=|>>>|>>|>|\\?|\\[|\\{|\\(|\\^|\\^=|\\||\\|=|\\|\\||~|\\n|\\b(case|if|select|unless|until|when|while)\\b)\\s*")
    mode16.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "case if select unless until when while" as Any])
    mode16.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("regexp")
            mode.contains = [
                .mode(mode3),
                .mode(mode4),
            ]
            mode.begin = .regex("/(?!\\/)")
            mode.end = .regex("/[a-z]*")
            return mode
        }()),
    ]
    mode16.relevance = 0

    mode17.scope = .single("meta")
    mode17.begin = .regex("@\\[")
    mode17.end = .regex("\\]")
    mode17.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode3),
            ]
            mode.scope = .single("string")
            return mode
        }()),
    ]

    mode18.scope = .single("variable")
    mode18.begin = .regex("(\\$\\W)|((\\$|@@?)(\\w+))(?=[^@$?])(?![A-Za-z])(?![@$?'])")

    mode19.scope = .single("comment")
    mode19.begin = .regex("#")
    mode19.end = .regex("$")
    mode19.contains = [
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

    mode20.scope = .single("class")
    mode20.beginKeywords = "class module struct"
    mode20.end = .regex("$|;")
    mode20.illegal = .regex("=")
    mode20.contains = [
        .mode(mode19),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("[A-Za-z_]\\w*(::\\w+)*(\\?|!)?")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("<")
            return mode
        }()),
    ]

    mode21.scope = .single("class")
    mode21.beginKeywords = "lib enum union"
    mode21.end = .regex("$|;")
    mode21.illegal = .regex("=")
    mode21.contains = [
        .mode(mode19),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("[A-Za-z_]\\w*(::\\w+)*(\\?|!)?")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode22.beginKeywords = "annotation"
    mode22.end = .regex("$|;")
    mode22.illegal = .regex("=")
    mode22.contains = [
        .mode(mode19),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("[A-Za-z_]\\w*(::\\w+)*(\\?|!)?")
            mode.relevance = 0
            return mode
        }()),
    ]
    mode22.relevance = 2

    mode23.scope = .single("function")
    mode23.beginKeywords = "def"
    mode23.end = .regex("\\B\\b")
    mode23.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("[a-zA-Z_]\\w*[!?=]?|[-+~]@|<<|>>|[=!]~|===?|<=>|[<>]=?|\\*\\*|[-/+%^&*~|]|//|//=|&[-+*]=?|&\\*\\*|\\[\\][=?]?")
            mode.relevance = 0
            mode.endsParent = true
            return mode
        }()),
    ]

    mode24.scope = .single("function")
    mode24.beginKeywords = "fun macro"
    mode24.end = .regex("\\B\\b")
    mode24.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("[a-zA-Z_]\\w*[!?=]?|[-+~]@|<<|>>|[=!]~|===?|<=>|[<>]=?|\\*\\*|[-/+%^&*~|]|//|//=|&[-+*]=?|&\\*\\*|\\[\\][=?]?")
            mode.relevance = 0
            mode.endsParent = true
            return mode
        }()),
    ]
    mode24.relevance = 2

    mode25.scope = .single("symbol")
    mode25.begin = .regex("[a-zA-Z_]\\w*(!|\\?)?:")
    mode25.relevance = 0

    mode26.scope = .single("symbol")
    mode26.begin = .regex(":")
    mode26.contains = [
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z_]\\w*[!?=]?|[-+~]@|<<|>>|[=!]~|===?|<=>|[<>]=?|\\*\\*|[-/+%^&*~|]|//|//=|&[-+*]=?|&\\*\\*|\\[\\][=?]?")
            return mode
        }()),
    ]
    mode26.relevance = 0

    mode27.scope = .single("number")
    mode27.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\b0b([01_]+)(_?[ui](8|16|32|64|128))?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0o([0-7_]+)(_?[ui](8|16|32|64|128))?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0x([A-Fa-f0-9_]+)(_?[ui](8|16|32|64|128))?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b([1-9][0-9_]*[0-9]|[0-9])(\\.[0-9][0-9_]*)?([eE]_?[-+]?[0-9_]*)?(_?f(32|64))?(?!_)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b([1-9][0-9_]*|0)(_?[ui](8|16|32|64|128))?")
            return mode
        }(),
    ]
    mode27.relevance = 0

    mode28.begin = .regex("\\(")
    mode28.end = .regex("\\)")
    mode28.contains = [
        .selfReference,
    ]

    mode29.begin = .regex("\\[")
    mode29.end = .regex("\\]")
    mode29.contains = [
        .selfReference,
    ]

    mode30.begin = .regex("\\{")
    mode30.end = .regex("\\}")
    mode30.contains = [
        .selfReference,
    ]

    mode31.begin = .regex("<")
    mode31.end = .regex(">")
    mode31.contains = [
        .selfReference,
    ]

    return lang
}

/// Register crystal language
public extension HighlightJS {
    func registerCrystal() {
        registerLanguage("crystal", definition: crystalLanguage)
    }
}
