// Auto-generated from highlight.js
// Language: java

import Foundation

/// java language definition
public func javaLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["synchronized", "abstract", "private", "var", "static", "if", "const ", "for", "while", "strictfp", "finally", "protected", "import", "native", "final", "void", "enum", "else", "break", "transient", "catch", "instanceof", "volatile", "case", "assert", "package", "default", "public", "try", "switch", "continue", "throws", "module", "requires", "exports", "do", "sealed", "yield", "permits", "goto", "when"] as Any, "literal": ["false", "true", "null"] as Any, "type": ["char", "boolean", "long", "float", "int", "byte", "short", "double"] as Any, "built_in": ["super", "this"] as Any])

    lang.name = "Java"
    lang.aliases = ["jsp"]
    lang.keywords = keywords1
    lang.illegal = .regex("<\\/|#")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*\\*")
            mode.end = .regex("\\*/")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\w+@")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("doctag")
                    mode.begin = .regex("@[A-Za-z]+")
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
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("import java\\.[a-z]+\\.")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "import" as Any])
            mode.relevance = 2
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
            mode.scope = .single("string")
            mode.contains = [
                .mode(mode3),
            ]
            return mode
        }()),
        .mode(mode4),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\b(?:class|interface|enum|extends|implements|new)"), .regex("\\s+"), .regex("[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*")])
            mode.scope = .multi([1: "keyword", 3: "title.class"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("non-sealed")
            mode.scope = .single("keyword")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "new throw return else yield assert"
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*"), .regex("(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?\\s+"), .regex("[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*"), .regex("(?:(?:\\s*\\[\\s*\\])+)?"), .regex("\\s*"), .regex("=(?!=)")])
            mode.scope = .multi([1: "type", 3: "variable", 6: "operator"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("record"), .regex("\\s+"), .regex("[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*")])
            mode.scope = .multi([1: "keyword", 3: "title.class"])
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode2),
                    ]
                    mode.endsParent = true
                    return mode
                }()),
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*"), .regex("(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:\\s*<\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)(?:\\s*,\\s*(?:\\?(?:\\s+(?:extends|super)\\s+[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?)?|[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*(?:\\.[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*)*(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?))*\\s*>)?(?:(?:\\s*\\[\\s*\\])+)?\\s+"), .regex("[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*"), .regex("\\s*(?=\\()")])
            mode.scope = .multi([1: "type", 3: "title.function"])
            mode.keywords = keywords1
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode6),
                        .mode(mode4),
                        .mode(mode5),
                        .mode(mode7),
                        .mode(mode2),
                    ]
                    return mode
                }()),
                .mode(mode1),
                .mode(mode2),
            ]
            return mode
        }()),
        .mode(mode7),
        .mode(mode6),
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

    mode4.scope = .single("string")
    mode4.begin = .regex("'")
    mode4.end = .regex("'")
    mode4.illegal = .regex("\\n")
    mode4.contains = [
        .mode(mode3),
    ]

    mode5.scope = .single("string")
    mode5.begin = .regex("\"")
    mode5.end = .regex("\"")
    mode5.illegal = .regex("\\n")
    mode5.contains = [
        .mode(mode3),
    ]

    mode6.scope = .single("meta")
    mode6.begin = .regex("@[À-ʸa-zA-Z_$][À-ʸa-zA-Z_$0-9]*")
    mode6.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .selfReference,
            ]
            return mode
        }()),
    ]

    mode7.scope = .single("number")
    mode7.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("(\\b([0-9](_*[0-9])*)((\\.([0-9](_*[0-9])*))|\\.)?|(\\.([0-9](_*[0-9])*)))[eE][+-]?([0-9](_*[0-9])*)[fFdD]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b([0-9](_*[0-9])*)((\\.([0-9](_*[0-9])*))[fFdD]?\\b|\\.([fFdD]\\b)?)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(\\.([0-9](_*[0-9])*))[fFdD]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b([0-9](_*[0-9])*)[fFdD]\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[xX](([0-9a-fA-F](_*[0-9a-fA-F])*)\\.?|([0-9a-fA-F](_*[0-9a-fA-F])*)?\\.([0-9a-fA-F](_*[0-9a-fA-F])*))[pP][+-]?([0-9](_*[0-9])*)[fFdD]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b(0|[1-9](_*[0-9])*)[lL]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[xX]([0-9a-fA-F](_*[0-9a-fA-F])*)[lL]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0(_*[0-7])*[lL]?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[bB][01](_*[01])*[lL]?\\b")
            return mode
        }(),
    ]
    mode7.relevance = 0

    return lang
}

/// Register java language
public extension HighlightJS {
    func registerJava() {
        registerLanguage("java", definition: javaLanguage)
    }
}
