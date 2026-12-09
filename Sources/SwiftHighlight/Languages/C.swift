// Auto-generated from highlight.js
// Language: c

import Foundation

/// c language definition
public func cLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["asm", "auto", "break", "case", "continue", "default", "do", "else", "enum", "extern", "for", "fortran", "goto", "if", "inline", "register", "restrict", "return", "sizeof", "typeof", "typeof_unqual", "struct", "switch", "typedef", "union", "volatile", "while", "_Alignas", "_Alignof", "_Atomic", "_Generic", "_Noreturn", "_Static_assert", "_Thread_local", "alignas", "alignof", "noreturn", "static_assert", "thread_local", "_Pragma"] as Any, "type": ["float", "double", "signed", "unsigned", "int", "short", "long", "char", "void", "_Bool", "_BitInt", "_Complex", "_Imaginary", "_Decimal32", "_Decimal64", "_Decimal96", "_Decimal128", "_Decimal64x", "_Decimal128x", "_Float16", "_Float32", "_Float64", "_Float128", "_Float32x", "_Float64x", "_Float128x", "const", "static", "constexpr", "complex", "bool", "imaginary"] as Any, "literal": ["true", "false", "NULL"] as Any, "built_in": ["stdin", "stdout", "stderr", "abort", "abs", "acos", "asin", "atan2", "atan", "calloc", "ceil", "cosh", "cos", "exit", "exp", "fabs", "floor", "fmod", "fprintf", "fputs", "free", "frexp", "fscanf", "isalnum", "isalpha", "iscntrl", "isdigit", "isgraph", "islower", "isprint", "ispunct", "isspace", "isupper", "isxdigit", "tolower", "toupper", "labs", "ldexp", "log10", "log", "malloc", "realloc", "memchr", "memcmp", "memcpy", "memset", "modf", "pow", "printf", "putchar", "puts", "scanf", "sinh", "sin", "snprintf", "sprintf", "sqrt", "sscanf", "strcat", "strchr", "strcmp", "strcpy", "strcspn", "strlen", "strncat", "strncmp", "strncpy", "strpbrk", "strrchr", "strspn", "strstr", "tanh", "tan", "vfprintf", "vprintf", "vsprintf"] as Any])

    lang.name = "C"
    lang.aliases = ["h"]
    lang.keywords = keywords1
    lang.disableAutodetect = true
    lang.illegal = .regex("</")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("=")
                    mode.end = .regex(";")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.beginKeywords = "new throw return else"
                    mode.end = .regex(";")
                    return mode
                }(),
            ]
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode1),
                .mode(mode8),
                .mode(mode12),
                .mode(mode6),
                .mode(mode7),
                .mode(mode9),
                .mode(mode2),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode8),
                        .mode(mode12),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode9),
                        .mode(mode2),
                        .selfReference,
                    ]
                    mode.relevance = 0
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("((decltype\\(auto\\)|(?:[a-zA-Z_]\\w*::)?[a-zA-Z_]\\w*(?:<[^<>]+>)?)[\\*&\\s]+){1,12}(?:[a-zA-Z_]\\w*::)?[a-zA-Z]\\w*\\s*\\(")
            mode.returnBegin = true
            mode.end = .regex("[{;=]")
            mode.excludeEnd = true
            mode.keywords = keywords1
            mode.illegal = .regex("[^\\w\\s\\*&:<>.]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("decltype\\(auto\\)")
                    mode.keywords = keywords1
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("(?:[a-zA-Z_]\\w*::)?[a-zA-Z]\\w*\\s*\\(")
                    mode.returnBegin = true
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("title.function")
                            mode.begin = .regex("(?:[a-zA-Z_]\\w*::)?[a-zA-Z]\\w*")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.relevance = 0
                    mode.match = .regex(",")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode2),
                        .mode(mode9),
                        .mode(mode12),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.keywords = keywords1
                            mode.relevance = 0
                            mode.contains = [
                                .selfReference,
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode2),
                                .mode(mode9),
                                .mode(mode12),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode(mode12),
                .mode(mode6),
                .mode(mode7),
                .mode(mode1),
                .mode(mode8),
            ]
            return mode
        }()),
        .mode(mode1),
        .mode(mode8),
        .mode(mode12),
        .mode(mode6),
        .mode(mode7),
        .mode(mode9),
        .mode(mode2),
        .mode(mode1),
        .mode(mode8),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z]\\w*::")
            mode.keywords = keywords1
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.beginKeywords = "enum class struct union"
            mode.end = .regex("[{;:<>=]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "final class struct"
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-zA-Z]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("meta")
    mode1.begin = .regex("#\\s*include\\b")
    mode1.end = .regex("$")
    mode1.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "include" as Any])
    mode1.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\n")
            return mode
        }()),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("<.*?>")
            return mode
        }()),
        .mode(mode6),
        .mode(mode7),
    ]

    mode2.scope = .single("string")
    mode2.variants = [
        mode3,
        mode4,
        mode5,
    ]

    mode3.begin = .regex("(u8?|U|L)?\"")
    mode3.end = .regex("\"")
    mode3.illegal = .regex("\\n")
    mode3.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode4.begin = .regex("(u8?|U|L)?'(\\\\(x[0-9A-Fa-f]{2}|u[0-9A-Fa-f]{4,8}|[0-7]{3}|\\S)|.)")
    mode4.end = .regex("'")
    mode4.illegal = .regex(".")

    mode5.begin = .regex("(?:u8?|U|L)?R\"([^()\\\\\\s\"]{0,16})\\(")
    mode5.end = .regex("\\)([^()\\\\\\s\"]{0,16})\"")
    mode5.onBegin = GrammarCallbacks.captureDelimiter
    mode5.onEnd = GrammarCallbacks.matchDelimiter

    mode6.scope = .single("comment")
    mode6.begin = .regex("//")
    mode6.end = .regex("$")
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\n")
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

    mode7.scope = .single("comment")
    mode7.begin = .regex("/\\*")
    mode7.end = .regex("\\*/")
    mode7.contains = [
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

    mode8.scope = .single("meta")
    mode8.end = .regex("$")
    mode8.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "if else elif endif define undef warning error line pragma _Pragma ifdef ifndef elifdef elifndef include" as Any])
    mode8.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("#\\s*define\\b")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("number")
                    mode.begin = .regex("[+-]?\\b[0-9](?:'?[0-9])*(?:'\\\\\\n[0-9](?:'?[0-9])*)+")
                    return mode
                }()),
                .mode(mode9),
                .mode(mode10),
                .mode(mode11),
                .mode(mode6),
                .mode(mode7),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#\\s*[a-z]+\\b")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[+-]?\\b[0-9](?:'?[0-9])*(?:'\\\\\\n[0-9](?:'?[0-9])*)*")
                    return mode
                }()),
                .mode(mode10),
                .mode(mode11),
                .mode(mode6),
                .mode(mode7),
            ]
            return mode
        }(),
    ]

    mode9.scope = .single("number")
    mode9.variants = [
        {
            let mode = Mode()
            mode.match = .regex("\\b(0b[01']+)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("(-?)\\b([\\d']+(\\.[\\d']*)?|\\.[\\d']+)((ll|LL|l|L)(u|U)?|(u|U)(ll|LL|l|L)?|f|F|b|B)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("(-?)\\b(0[xX][a-fA-F0-9]+(?:'[a-fA-F0-9]+)*(?:\\.[a-fA-F0-9]*(?:'[a-fA-F0-9]*)*)?(?:[pP][-+]?[0-9]+)?(l|L)?(u|U)?)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("(-?)\\b\\d+(?:'\\d+)*(?:\\.\\d*(?:'\\d*)*)?(?:[eE][-+]?\\d+)?")
            return mode
        }(),
    ]
    mode9.relevance = 0

    mode10.begin = .regex("\\\\\\n")
    mode10.relevance = 0

    mode11.scope = .single("string")
    mode11.variants = [
        mode3,
        mode4,
        mode5,
    ]

    mode12.scope = .single("type")
    mode12.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\b[a-z\\d_]*_t\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\batomic_(?:bool|char|schar|uchar|short|ushort|int|uint|long|ulong|llong|ullong|char16_t|char32_t|wchar_t|int_least8_t|uint_least8_t|int_least16_t|uint_least16_t|int_least32_t|uint_least32_t|int_least64_t|uint_least64_t|int_fast8_t|uint_fast8_t|int_fast16_t|uint_fast16_t|int_fast32_t|uint_fast32_t|int_fast64_t|uint_fast64_t|intptr_t|uintptr_t|size_t|ptrdiff_t|intmax_t|uintmax_t)\\b")
            return mode
        }(),
    ]

    return lang
}

/// Register c language
public extension HighlightJS {
    func registerC() {
        registerLanguage("c", definition: cLanguage)
    }
}
