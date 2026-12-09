// Auto-generated from highlight.js
// Language: vbnet

import Foundation

/// vbnet language definition
public func vbnetLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()

    lang.name = "Visual Basic .NET"
    lang.aliases = ["vb"]
    lang.caseInsensitive = true
    lang.classNameAliases = ["label": "symbol"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "addhandler alias aggregate ansi as async assembly auto binary by byref byval call case catch class compare const continue custom declare default delegate dim distinct do each equals else elseif end enum erase error event exit explicit finally for friend from function get global goto group handles if implements imports in inherits interface into iterator join key let lib loop me mid module mustinherit mustoverride mybase myclass namespace narrowing next notinheritable notoverridable of off on operator option optional order overloads overridable overrides paramarray partial preserve private property protected public raiseevent readonly redim removehandler resume return select set shadows shared skip static step stop structure strict sub synclock take text then throw to try unicode until using when where while widening with withevents writeonly yield" as Any, "built_in": "addressof and andalso await directcast gettype getxmlnamespace is isfalse isnot istrue like mod nameof new not or orelse trycast typeof xor cbool cbyte cchar cdate cdbl cdec cint clng cobj csbyte cshort csng cstr cuint culng cushort" as Any, "type": "boolean byte char date decimal double integer long object sbyte short single string uinteger ulong ushort" as Any, "literal": "true false nothing" as Any])
    lang.illegal = .regex("//|\\{|\\}|endif|gosub|variant|wend|^\\$ ")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"(\"\"|[^/n])\"C\\b")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\"\"")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("literal")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("# *(?:\\d{4}-\\d{1,2}-\\d{1,2}|\\d{1,2}\\/\\d{1,2}\\/\\d{4}) *#")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("# *\\d{1,2}(:\\d{1,2}){1,2} *#")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("# *(\\d|1[012])(:\\d+){0,2} *(AM|PM) *#")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("# *(?:\\d{4}-\\d{1,2}-\\d{1,2}|\\d{1,2}\\/\\d{1,2}\\/\\d{4}) +(?:(\\d|1[012])(:\\d+){0,2} *(AM|PM)|\\d{1,2}(:\\d{1,2}){1,2}) *#")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.relevance = 0
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("\\b\\d[\\d_]*((\\.[\\d_]+(E[+-]?[\\d_]+)?)|(E[+-]?[\\d_]+))[RFD@!#]?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\b\\d[\\d_]*((U?[SIL])|[%&])?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("&H[\\dA-F_]+((U?[SIL])|[%&])?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("&O[0-7_]+((U?[SIL])|[%&])?")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("&B[01_]+((U?[SIL])|[%&])?")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("label")
            mode.begin = .regex("^\\w+:")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("'''")
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("doctag")
                    mode.begin = .regex("<\\/?")
                    mode.end = .regex(">")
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
            return mode
        }()),
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("[\\t ]*#(const|disable|else|elseif|enable|end|externalsource|if|region)\\b")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "const disable else elseif enable end externalsource if region then" as Any])
            mode.contains = [
                .mode(mode1),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("comment")
    mode1.end = .regex("$")
    mode1.contains = [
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
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("([\\t ]|^)REM(?=\\s)")
            return mode
        }(),
    ]

    return lang
}

/// Register vbnet language
public extension HighlightJS {
    func registerVbnet() {
        registerLanguage("vbnet", definition: vbnetLanguage)
    }
}
