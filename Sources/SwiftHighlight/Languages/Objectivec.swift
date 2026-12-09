// Auto-generated from highlight.js
// Language: objectivec

import Foundation

/// objectivec language definition
public func objectivecLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()

    lang.name = "Objective-C"
    lang.aliases = ["mm", "objc", "obj-c", "obj-c++", "objective-c++"]
    lang.keywords = .grouped(["$pattern": "[a-zA-Z@][a-zA-Z0-9_]*" as Any, "variable.language": ["this", "super"] as Any, "keyword": ["while", "export", "sizeof", "typedef", "const", "struct", "for", "union", "volatile", "static", "mutable", "if", "do", "return", "goto", "enum", "else", "break", "extern", "asm", "case", "default", "register", "explicit", "typename", "switch", "continue", "inline", "readonly", "assign", "readwrite", "self", "@synchronized", "typeof", "nonatomic", "IBOutlet", "IBAction", "strong", "weak", "copy", "in", "out", "inout", "bycopy", "byref", "oneway", "__strong", "__weak", "__block", "__autoreleasing", "@private", "@protected", "@public", "@try", "@property", "@end", "@throw", "@catch", "@finally", "@autoreleasepool", "@synthesize", "@dynamic", "@selector", "@optional", "@required", "@encode", "@package", "@import", "@defs", "@compatibility_alias", "__bridge", "__bridge_transfer", "__bridge_retained", "__bridge_retain", "__covariant", "__contravariant", "__kindof", "_Nonnull", "_Nullable", "_Null_unspecified", "__FUNCTION__", "__PRETTY_FUNCTION__", "__attribute__", "getter", "setter", "retain", "unsafe_unretained", "nonnull", "nullable", "null_unspecified", "null_resettable", "class", "instancetype", "NS_DESIGNATED_INITIALIZER", "NS_UNAVAILABLE", "NS_REQUIRES_SUPER", "NS_RETURNS_INNER_POINTER", "NS_INLINE", "NS_AVAILABLE", "NS_DEPRECATED", "NS_ENUM", "NS_OPTIONS", "NS_SWIFT_UNAVAILABLE", "NS_ASSUME_NONNULL_BEGIN", "NS_ASSUME_NONNULL_END", "NS_REFINED_FOR_SWIFT", "NS_SWIFT_NAME", "NS_SWIFT_NOTHROW", "NS_DURING", "NS_HANDLER", "NS_ENDHANDLER", "NS_VALUERETURN", "NS_VOIDRETURN"] as Any, "literal": ["false", "true", "FALSE", "TRUE", "nil", "YES", "NO", "NULL"] as Any, "built_in": ["dispatch_once_t", "dispatch_queue_t", "dispatch_sync", "dispatch_async", "dispatch_once"] as Any, "type": ["int", "float", "char", "unsigned", "signed", "short", "long", "double", "wchar_t", "unichar", "void", "bool", "BOOL", "id|0", "_Bool"] as Any])
    lang.illegal = .regex("</")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("built_in")
            mode.begin = .regex("\\b(AV|CA|CF|CG|CI|CL|CM|CN|CT|MK|MP|MTK|MTL|NS|SCN|SK|UI|WK|XC)\\w+")
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("@\"")
                    mode.end = .regex("\"")
                    mode.illegal = .regex("\\n")
                    mode.contains = [
                        .mode(mode3),
                    ]
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("#\\s*[a-z]+\\b")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "if else elif endif define undef warning error line pragma ifdef ifndef include" as Any])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\\\\\n")
                    mode.relevance = 0
                    return mode
                }()),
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
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("<.*?>")
                    mode.end = .regex("$")
                    mode.illegal = .regex("\\n")
                    return mode
                }()),
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.begin = .regex("(@interface|@class|@protocol|@implementation)\\b")
            mode.end = .regex("(\\{|$)")
            mode.excludeEnd = true
            mode.keywords = .grouped(["$pattern": "[a-zA-Z@][a-zA-Z0-9_]*" as Any, "keyword": ["@interface", "@class", "@protocol", "@implementation"] as Any])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-zA-Z_]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\.[a-zA-Z_]\\w*")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode1.scope = .single("comment")
    mode1.begin = .regex("//")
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

    mode2.scope = .single("comment")
    mode2.begin = .regex("/\\*")
    mode2.end = .regex("\\*/")
    mode2.contains = [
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

    mode3.begin = .regex("\\\\[\\s\\S]")
    mode3.relevance = 0

    return lang
}

/// Register objectivec language
public extension HighlightJS {
    func registerObjectivec() {
        registerLanguage("objectivec", definition: objectivecLanguage)
    }
}
