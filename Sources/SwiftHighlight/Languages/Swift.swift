// Auto-generated from highlight.js
// Language: swift

import Foundation

/// swift language definition
public func swiftLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "(?:\\b\\w+|#\\w+)" as Any, "keyword": ["actor", "any", "associatedtype", "async", "await", "as", "borrowing", "break", "case", "catch", "class", "consume", "consuming", "continue", "convenience", "copy", "default", "defer", "deinit", "didSet", "distributed", "do", "dynamic", "each", "else", "enum", "extension", "fallthrough", "fileprivate", "final", "for", "func", "get", "guard", "if", "import", "indirect", "infix", "inout", "internal", "in", "is", "isolated", "nonisolated", "lazy", "let", "macro", "mutating", "nonmutating", "open", "operator", "optional", "override", "package", "postfix", "precedencegroup", "prefix", "private", "protocol", "public", "repeat", "required", "rethrows", "return", "set", "some", "static", "struct", "subscript", "super", "switch", "throws", "throw", "try", "typealias", "unowned", "var", "weak", "where", "while", "willSet", "_|0", "#colorLiteral", "#column", "#dsohandle", "#else", "#elseif", "#endif", "#error", "#file", "#fileID", "#fileLiteral", "#filePath", "#function", "#if", "#imageLiteral", "#keyPath", "#line", "#selector", "#sourceLocation", "#warning"] as Any, "literal": ["false", "nil", "true"] as Any])

    lang.name = "Swift"
    lang.keywords = keywords1
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("(func|macro)"), .regex("\\s+"), .regex("(?:`(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*`|(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*|(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])(?:(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])|[\\u0300-\\u036F]|[\\u1DC0-\\u1DFF]|[\\u20D0-\\u20FF]|[\\uFE00-\\uFE0F]|[\\uFE20-\\uFE2F])*)")])
            mode.scope = .multi([1: "keyword", 3: "title.function"])
            mode.contains = [
                .mode(mode3),
                .mode(mode19),
                .mode(mode24),
            ]
            mode.illegal = .array([.regex("\\["), .regex("%")])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\b(?:subscript|init[?!]?)"), .regex("\\s*(?=[<(])")])
            mode.scope = .multi([1: "keyword"])
            mode.contains = [
                .mode(mode3),
                .mode(mode19),
                .mode(mode24),
            ]
            mode.illegal = .regex("\\[|%")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\bclass\\b"), .regex("\\s+"), .regex("func\\b"), .regex("\\s+"), .regex("\\b[A-Za-z_][A-Za-z0-9_]*\\b")])
            mode.scope = .multi([1: "keyword", 3: "keyword", 5: "title.function"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\bclass\\b"), .regex("\\s+"), .regex("var\\b")])
            mode.scope = .multi([1: "keyword", 3: "keyword"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("\\b(struct|protocol|class|extension|enum|actor)"), .regex("\\s+"), .regex("(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*"), .regex("\\s*")])
            mode.beginScope = .multi([1: "keyword", 3: "title.class"])
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode3),
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex(":")
                    mode.end = .regex("\\{")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("title.class.inherited")
                            mode.match = .regex("[A-Z](?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*")
                            return mode
                        }()),
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                    ]
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("operator"), .regex("\\s+"), .regex("(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])(?:(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])|[\\u0300-\\u036F]|[\\u1DC0-\\u1DFF]|[\\u20D0-\\u20FF]|[\\uFE00-\\uFE0F]|[\\uFE20-\\uFE2F])*")])
            mode.scope = .multi([1: "keyword", 3: "title"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .array([.regex("precedencegroup"), .regex("\\s+"), .regex("[A-Z](?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*")])
            mode.scope = .multi([1: "keyword", 3: "title"])
            mode.contains = [
                .mode(mode4),
            ]
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["assignment", "associativity", "higherThan", "left", "lowerThan", "none", "right", "false", "nil", "true"] as Any])
            mode.end = .regex("\\}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "import"
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode(mode21),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode13),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode8),
        .mode(mode17),
        .mode(mode18),
        .mode(mode4),
        .mode(mode20),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .array([.regex("\\."), .regex("(?:`(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*`|(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*|(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])(?:(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])|[\\u0300-\\u036F]|[\\u1DC0-\\u1DFF]|[\\u20D0-\\u20FF]|[\\uFE00-\\uFE0F]|[\\uFE20-\\uFE2F])*)"), .regex("(?=[^\\S\\r\\n]*\\()")])
                    mode.scope = .multi([2: "title.function.invoke"])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("\\."), .regex("(?:`(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*`|(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*|(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])(?:(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])|[\\u0300-\\u036F]|[\\u1DC0-\\u1DFF]|[\\u20D0-\\u20FF]|[\\uFE00-\\uFE0F]|[\\uFE20-\\uFE2F])*)"), .regex("(?![^\\S\\r\\n]*\\()")])
                    mode.scope = .multi([2: "property"])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.scope = .single("title.function.invoke")
                    mode.match = .regex("(?:\\b|#)(?!(?:actor[^\\S\\r\\n]*\\(|any[^\\S\\r\\n]*\\(|associatedtype[^\\S\\r\\n]*\\(|async[^\\S\\r\\n]*\\(|await[^\\S\\r\\n]*\\(|as\\?[^\\S\\r\\n]*\\(|as![^\\S\\r\\n]*\\(|as[^\\S\\r\\n]*\\(|borrowing[^\\S\\r\\n]*\\(|break[^\\S\\r\\n]*\\(|case[^\\S\\r\\n]*\\(|catch[^\\S\\r\\n]*\\(|class[^\\S\\r\\n]*\\(|consume[^\\S\\r\\n]*\\(|consuming[^\\S\\r\\n]*\\(|continue[^\\S\\r\\n]*\\(|convenience[^\\S\\r\\n]*\\(|copy[^\\S\\r\\n]*\\(|default[^\\S\\r\\n]*\\(|defer[^\\S\\r\\n]*\\(|deinit[^\\S\\r\\n]*\\(|didSet[^\\S\\r\\n]*\\(|distributed[^\\S\\r\\n]*\\(|do[^\\S\\r\\n]*\\(|dynamic[^\\S\\r\\n]*\\(|each[^\\S\\r\\n]*\\(|else[^\\S\\r\\n]*\\(|enum[^\\S\\r\\n]*\\(|extension[^\\S\\r\\n]*\\(|fallthrough[^\\S\\r\\n]*\\(|fileprivate\\(set\\)[^\\S\\r\\n]*\\(|fileprivate[^\\S\\r\\n]*\\(|final[^\\S\\r\\n]*\\(|for[^\\S\\r\\n]*\\(|func[^\\S\\r\\n]*\\(|get[^\\S\\r\\n]*\\(|guard[^\\S\\r\\n]*\\(|if[^\\S\\r\\n]*\\(|import[^\\S\\r\\n]*\\(|indirect[^\\S\\r\\n]*\\(|infix[^\\S\\r\\n]*\\(|init\\?[^\\S\\r\\n]*\\(|init![^\\S\\r\\n]*\\(|inout[^\\S\\r\\n]*\\(|internal\\(set\\)[^\\S\\r\\n]*\\(|internal[^\\S\\r\\n]*\\(|in[^\\S\\r\\n]*\\(|is[^\\S\\r\\n]*\\(|isolated[^\\S\\r\\n]*\\(|nonisolated[^\\S\\r\\n]*\\(|lazy[^\\S\\r\\n]*\\(|let[^\\S\\r\\n]*\\(|macro[^\\S\\r\\n]*\\(|mutating[^\\S\\r\\n]*\\(|nonmutating[^\\S\\r\\n]*\\(|open\\(set\\)[^\\S\\r\\n]*\\(|open[^\\S\\r\\n]*\\(|operator[^\\S\\r\\n]*\\(|optional[^\\S\\r\\n]*\\(|override[^\\S\\r\\n]*\\(|package[^\\S\\r\\n]*\\(|postfix[^\\S\\r\\n]*\\(|precedencegroup[^\\S\\r\\n]*\\(|prefix[^\\S\\r\\n]*\\(|private\\(set\\)[^\\S\\r\\n]*\\(|private[^\\S\\r\\n]*\\(|protocol[^\\S\\r\\n]*\\(|public\\(set\\)[^\\S\\r\\n]*\\(|public[^\\S\\r\\n]*\\(|repeat[^\\S\\r\\n]*\\(|required[^\\S\\r\\n]*\\(|rethrows[^\\S\\r\\n]*\\(|return[^\\S\\r\\n]*\\(|set[^\\S\\r\\n]*\\(|some[^\\S\\r\\n]*\\(|static[^\\S\\r\\n]*\\(|struct[^\\S\\r\\n]*\\(|subscript[^\\S\\r\\n]*\\(|super[^\\S\\r\\n]*\\(|switch[^\\S\\r\\n]*\\(|throws[^\\S\\r\\n]*\\(|throw[^\\S\\r\\n]*\\(|try\\?[^\\S\\r\\n]*\\(|try![^\\S\\r\\n]*\\(|try[^\\S\\r\\n]*\\(|typealias[^\\S\\r\\n]*\\(|unowned\\(safe\\)[^\\S\\r\\n]*\\(|unowned\\(unsafe\\)[^\\S\\r\\n]*\\(|unowned[^\\S\\r\\n]*\\(|var[^\\S\\r\\n]*\\(|weak[^\\S\\r\\n]*\\(|where[^\\S\\r\\n]*\\(|while[^\\S\\r\\n]*\\(|willSet[^\\S\\r\\n]*\\(|abs[^\\S\\r\\n]*\\(|all[^\\S\\r\\n]*\\(|any[^\\S\\r\\n]*\\(|assert[^\\S\\r\\n]*\\(|assertionFailure[^\\S\\r\\n]*\\(|debugPrint[^\\S\\r\\n]*\\(|dump[^\\S\\r\\n]*\\(|fatalError[^\\S\\r\\n]*\\(|getVaList[^\\S\\r\\n]*\\(|isKnownUniquelyReferenced[^\\S\\r\\n]*\\(|max[^\\S\\r\\n]*\\(|min[^\\S\\r\\n]*\\(|numericCast[^\\S\\r\\n]*\\(|pointwiseMax[^\\S\\r\\n]*\\(|pointwiseMin[^\\S\\r\\n]*\\(|precondition[^\\S\\r\\n]*\\(|preconditionFailure[^\\S\\r\\n]*\\(|print[^\\S\\r\\n]*\\(|readLine[^\\S\\r\\n]*\\(|repeatElement[^\\S\\r\\n]*\\(|sequence[^\\S\\r\\n]*\\(|stride[^\\S\\r\\n]*\\(|swap[^\\S\\r\\n]*\\(|swift_unboxFromSwiftValueWithType[^\\S\\r\\n]*\\(|transcode[^\\S\\r\\n]*\\(|type[^\\S\\r\\n]*\\(|unsafeBitCast[^\\S\\r\\n]*\\(|unsafeDowncast[^\\S\\r\\n]*\\(|withExtendedLifetime[^\\S\\r\\n]*\\(|withUnsafeMutablePointer[^\\S\\r\\n]*\\(|withUnsafePointer[^\\S\\r\\n]*\\(|withVaList[^\\S\\r\\n]*\\(|withoutActuallyEscaping[^\\S\\r\\n]*\\(|zip[^\\S\\r\\n]*\\())(?:`(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*`|(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*|(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])(?:(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])|[\\u0300-\\u036F]|[\\u1DC0-\\u1DFF]|[\\u20D0-\\u20FF]|[\\uFE00-\\uFE0F]|[\\uFE20-\\uFE2F])*)(?=[^\\S\\r\\n]*\\()")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.scope = .single("title.function.invoke")
                    mode.match = .regex("`(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*`(?=[^\\S\\r\\n]*\\()")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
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

    mode3.begin = .regex("<")
    mode3.end = .regex(">")
    mode3.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "repeat each" as Any])
    mode3.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode4),
    ]

    mode4.match = .regex("(?=\\b[A-Z])")
    mode4.relevance = 0
    mode4.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("type")
            mode.match = .regex("(AV|CA|CF|CG|CI|CL|CM|CN|CT|MK|MP|MTK|MTL|NS|SCN|SK|UI|WK|XC)(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])+")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("type")
            mode.match = .regex("[A-Z](?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("[?!]+")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\.\\.\\.")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\s+&\\s+(?=[A-Z](?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("<")
            mode.end = .regex(">")
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
                .mode(mode8),
                .mode(mode17),
                .mode(mode18),
                .mode(mode9),
                .mode(mode4),
            ]
            return mode
        }()),
    ]

    mode5.match = .array([.regex("\\."), .regex("(?:\\bProtocol\\b|\\bType\\b|\\binit\\b|\\bself\\b)")])
    mode5.scope = .multi([2: "keyword"])

    mode6.match = .array([.regex("\\."), .regex("(?:\\bactor\\b|\\bany\\b|\\bassociatedtype\\b|\\basync\\b|\\bawait\\b|\\bas\\?\\B|\\bas!\\B|\\bas\\b|\\bborrowing\\b|\\bbreak\\b|\\bcase\\b|\\bcatch\\b|\\bclass\\b|\\bconsume\\b|\\bconsuming\\b|\\bcontinue\\b|\\bconvenience\\b|\\bcopy\\b|\\bdefault\\b|\\bdefer\\b|\\bdeinit\\b|\\bdidSet\\b|\\bdistributed\\b|\\bdo\\b|\\bdynamic\\b|\\beach\\b|\\belse\\b|\\benum\\b|\\bextension\\b|\\bfallthrough\\b|\\bfileprivate\\(set\\)\\B|\\bfileprivate\\b|\\bfinal\\b|\\bfor\\b|\\bfunc\\b|\\bget\\b|\\bguard\\b|\\bif\\b|\\bimport\\b|\\bindirect\\b|\\binfix\\b|\\binit\\?\\B|\\binit!\\B|\\binout\\b|\\binternal\\(set\\)\\B|\\binternal\\b|\\bin\\b|\\bis\\b|\\bisolated\\b|\\bnonisolated\\b|\\blazy\\b|\\blet\\b|\\bmacro\\b|\\bmutating\\b|\\bnonmutating\\b|\\bopen\\(set\\)\\B|\\bopen\\b|\\boperator\\b|\\boptional\\b|\\boverride\\b|\\bpackage\\b|\\bpostfix\\b|\\bprecedencegroup\\b|\\bprefix\\b|\\bprivate\\(set\\)\\B|\\bprivate\\b|\\bprotocol\\b|\\bpublic\\(set\\)\\B|\\bpublic\\b|\\brepeat\\b|\\brequired\\b|\\brethrows\\b|\\breturn\\b|\\bset\\b|\\bsome\\b|\\bstatic\\b|\\bstruct\\b|\\bsubscript\\b|\\bsuper\\b|\\bswitch\\b|\\bthrows\\b|\\bthrow\\b|\\btry\\?\\B|\\btry!\\B|\\btry\\b|\\btypealias\\b|\\bunowned\\(safe\\)\\B|\\bunowned\\(unsafe\\)\\B|\\bunowned\\b|\\bvar\\b|\\bweak\\b|\\bwhere\\b|\\bwhile\\b|\\bwillSet\\b)"), .regex("(?![^\\S\\r\\n]*\\()")])
    mode6.scope = .multi([2: "property"])

    mode7.variants = [
        {
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.match = .regex("(?:\\bas\\?\\B|\\bas!\\B|\\bfileprivate\\(set\\)\\B|\\binit\\?\\B|\\binit!\\B|\\binternal\\(set\\)\\B|\\bopen\\(set\\)\\B|\\bprivate\\(set\\)\\B|\\bpublic\\(set\\)\\B|\\btry\\?\\B|\\btry!\\B|\\bunowned\\(safe\\)\\B|\\bunowned\\(unsafe\\)\\B|\\bAny\\b|\\bSelf\\b|\\binit\\b|\\bself\\b)")
            return mode
        }(),
    ]

    mode8.match = .regex("(@|#(un)?)available")
    mode8.scope = .single("keyword")
    mode8.starts = {
        let mode = Mode()
        mode.contains = [
            .mode({
                let mode = Mode()
                mode.begin = .regex("\\(")
                mode.end = .regex("\\)")
                mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["iOS", "iOSApplicationExtension", "macOS", "macOSApplicationExtension", "macCatalyst", "macCatalystApplicationExtension", "watchOS", "watchOSApplicationExtension", "tvOS", "tvOSApplicationExtension", "swift"] as Any])
                mode.contains = [
                    .mode(mode9),
                    .mode(mode10),
                    .mode(mode11),
                    .mode(mode12),
                ]
                return mode
            }()),
        ]
        return mode
    }()

    mode9.match = .regex("->")
    mode9.relevance = 0

    mode10.scope = .single("operator")
    mode10.relevance = 0
    mode10.variants = [
        {
            let mode = Mode()
            mode.match = .regex("(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])(?:(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])|[\\u0300-\\u036F]|[\\u1DC0-\\u1DFF]|[\\u20D0-\\u20FF]|[\\uFE00-\\uFE0F]|[\\uFE20-\\uFE2F])*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\.(\\.|(?:(?:[/=\\-+!*%<>&|^~?]|[\\u00A1-\\u00A7]|[\\u00A9\\u00AB]|[\\u00AC\\u00AE]|[\\u00B0\\u00B1]|[\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7]|[\\u2016-\\u2017]|[\\u2020-\\u2027]|[\\u2030-\\u203E]|[\\u2041-\\u2053]|[\\u2055-\\u205E]|[\\u2190-\\u23FF]|[\\u2500-\\u2775]|[\\u2794-\\u2BFF]|[\\u2E00-\\u2E7F]|[\\u3001-\\u3003]|[\\u3008-\\u3020]|[\\u3030])|[\\u0300-\\u036F]|[\\u1DC0-\\u1DFF]|[\\u20D0-\\u20FF]|[\\uFE00-\\uFE0F]|[\\uFE20-\\uFE2F]))+")
            return mode
        }(),
    ]

    mode11.scope = .single("number")
    mode11.relevance = 0
    mode11.variants = [
        {
            let mode = Mode()
            mode.match = .regex("\\b(([0-9]_*)+)(\\.(([0-9]_*)+))?([eE][+-]?(([0-9]_*)+))?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\b0x(([0-9a-fA-F]_*)+)(\\.(([0-9a-fA-F]_*)+))?([pP][+-]?(([0-9]_*)+))?\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\b0o([0-7]_*)+\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\b0b([01]_*)+\\b")
            return mode
        }(),
    ]

    mode12.scope = .single("string")
    mode12.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\"\"\"")
            mode.end = .regex("\"\"\"")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\[0\\\\tnr\"']")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\u\\{[0-9a-fA-F]{1,8}\\}")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.match = .regex("\\\\[\\t ]*(?:[\\r\\n]|\\r\\n)")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\\\\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode13),
                        .mode(mode9),
                        .mode(mode10),
                        .mode(mode11),
                        .mode(mode12),
                        .mode(mode14),
                        .mode(mode15),
                        .mode(mode16),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.contains = [
                                .selfReference,
                                .mode(mode5),
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode13),
                                .mode(mode9),
                                .mode(mode10),
                                .mode(mode11),
                                .mode(mode12),
                                .mode(mode14),
                                .mode(mode15),
                                .mode(mode16),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#\"\"\"")
            mode.end = .regex("\"\"\"#")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\#[0\\\\tnr\"']")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\#u\\{[0-9a-fA-F]{1,8}\\}")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.match = .regex("\\\\#[\\t ]*(?:[\\r\\n]|\\r\\n)")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\\\#\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode13),
                        .mode(mode9),
                        .mode(mode10),
                        .mode(mode11),
                        .mode(mode12),
                        .mode(mode14),
                        .mode(mode15),
                        .mode(mode16),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.contains = [
                                .selfReference,
                                .mode(mode5),
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode13),
                                .mode(mode9),
                                .mode(mode10),
                                .mode(mode11),
                                .mode(mode12),
                                .mode(mode14),
                                .mode(mode15),
                                .mode(mode16),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("##\"\"\"")
            mode.end = .regex("\"\"\"##")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\##[0\\\\tnr\"']")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\##u\\{[0-9a-fA-F]{1,8}\\}")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.match = .regex("\\\\##[\\t ]*(?:[\\r\\n]|\\r\\n)")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\\\##\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode13),
                        .mode(mode9),
                        .mode(mode10),
                        .mode(mode11),
                        .mode(mode12),
                        .mode(mode14),
                        .mode(mode15),
                        .mode(mode16),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.contains = [
                                .selfReference,
                                .mode(mode5),
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode13),
                                .mode(mode9),
                                .mode(mode10),
                                .mode(mode11),
                                .mode(mode12),
                                .mode(mode14),
                                .mode(mode15),
                                .mode(mode16),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("###\"\"\"")
            mode.end = .regex("\"\"\"###")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\###[0\\\\tnr\"']")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\###u\\{[0-9a-fA-F]{1,8}\\}")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.match = .regex("\\\\###[\\t ]*(?:[\\r\\n]|\\r\\n)")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\\\###\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode13),
                        .mode(mode9),
                        .mode(mode10),
                        .mode(mode11),
                        .mode(mode12),
                        .mode(mode14),
                        .mode(mode15),
                        .mode(mode16),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.contains = [
                                .selfReference,
                                .mode(mode5),
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode13),
                                .mode(mode9),
                                .mode(mode10),
                                .mode(mode11),
                                .mode(mode12),
                                .mode(mode14),
                                .mode(mode15),
                                .mode(mode16),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\[0\\\\tnr\"']")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\u\\{[0-9a-fA-F]{1,8}\\}")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\\\\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode13),
                        .mode(mode9),
                        .mode(mode10),
                        .mode(mode11),
                        .mode(mode12),
                        .mode(mode14),
                        .mode(mode15),
                        .mode(mode16),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.contains = [
                                .selfReference,
                                .mode(mode5),
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode13),
                                .mode(mode9),
                                .mode(mode10),
                                .mode(mode11),
                                .mode(mode12),
                                .mode(mode14),
                                .mode(mode15),
                                .mode(mode16),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#\"")
            mode.end = .regex("\"#")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\#[0\\\\tnr\"']")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\#u\\{[0-9a-fA-F]{1,8}\\}")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\\\#\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode13),
                        .mode(mode9),
                        .mode(mode10),
                        .mode(mode11),
                        .mode(mode12),
                        .mode(mode14),
                        .mode(mode15),
                        .mode(mode16),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.contains = [
                                .selfReference,
                                .mode(mode5),
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode13),
                                .mode(mode9),
                                .mode(mode10),
                                .mode(mode11),
                                .mode(mode12),
                                .mode(mode14),
                                .mode(mode15),
                                .mode(mode16),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("##\"")
            mode.end = .regex("\"##")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\##[0\\\\tnr\"']")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\##u\\{[0-9a-fA-F]{1,8}\\}")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\\\##\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode13),
                        .mode(mode9),
                        .mode(mode10),
                        .mode(mode11),
                        .mode(mode12),
                        .mode(mode14),
                        .mode(mode15),
                        .mode(mode16),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.contains = [
                                .selfReference,
                                .mode(mode5),
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode13),
                                .mode(mode9),
                                .mode(mode10),
                                .mode(mode11),
                                .mode(mode12),
                                .mode(mode14),
                                .mode(mode15),
                                .mode(mode16),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("###\"")
            mode.end = .regex("\"###")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\###[0\\\\tnr\"']")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.match = .regex("\\\\###u\\{[0-9a-fA-F]{1,8}\\}")
                            return mode
                        }(),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("subst")
                    mode.begin = .regex("\\\\###\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode13),
                        .mode(mode9),
                        .mode(mode10),
                        .mode(mode11),
                        .mode(mode12),
                        .mode(mode14),
                        .mode(mode15),
                        .mode(mode16),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.contains = [
                                .selfReference,
                                .mode(mode5),
                                .mode(mode6),
                                .mode(mode7),
                                .mode(mode13),
                                .mode(mode9),
                                .mode(mode10),
                                .mode(mode11),
                                .mode(mode12),
                                .mode(mode14),
                                .mode(mode15),
                                .mode(mode16),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
    ]

    mode13.scope = .single("built_in")
    mode13.match = .regex("\\b(?:abs|all|any|assert|assertionFailure|debugPrint|dump|fatalError|getVaList|isKnownUniquelyReferenced|max|min|numericCast|pointwiseMax|pointwiseMin|precondition|preconditionFailure|print|readLine|repeatElement|sequence|stride|swap|swift_unboxFromSwiftValueWithType|transcode|type|unsafeBitCast|unsafeDowncast|withExtendedLifetime|withUnsafeMutablePointer|withUnsafePointer|withVaList|withoutActuallyEscaping|zip)(?=[^\\S\\r\\n]*\\()")

    mode14.match = .regex("`(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*`")

    mode15.scope = .single("variable")
    mode15.match = .regex("\\$\\d+")

    mode16.scope = .single("variable")
    mode16.match = .regex("\\$(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])+")

    mode17.scope = .single("keyword")
    mode17.match = .regex("@(?:attached|autoclosure|convention\\((?:swift|block|c)\\)|discardableResult|dynamicCallable|dynamicMemberLookup|escaping|freestanding|frozen|GKInspectable|IBAction|IBDesignable|IBInspectable|IBOutlet|IBSegueAction|inlinable|main|nonobjc|NSApplicationMain|NSCopying|NSManaged|objc\\((?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*\\)|objc|objcMembers|propertyWrapper|requires_stored_property_inits|resultBuilder|Sendable|testable|UIApplicationMain|unchecked|unknown|usableFromInline|warn_unqualified_access)(?=(?:\\(|\\s+))")

    mode18.scope = .single("meta")
    mode18.match = .regex("@(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*")

    mode19.begin = .regex("\\(")
    mode19.end = .regex("\\)")
    mode19.keywords = keywords1
    mode19.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("(?:(?=(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*\\s*:)|(?=(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*\\s+(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*\\s*:))")
            mode.end = .regex(":")
            mode.relevance = 0
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("keyword")
                    mode.match = .regex("\\b_\\b")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.match = .regex("(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode8),
        .mode(mode17),
        .mode(mode18),
        .mode(mode4),
        .mode(mode20),
    ]
    mode19.endsParent = true
    mode19.illegal = .regex("[\"']")

    mode20.begin = .regex("\\(")
    mode20.end = .regex("\\)")
    mode20.relevance = 0
    mode20.keywords = keywords1
    mode20.contains = [
        .selfReference,
        .mode({
            let mode = Mode()
            mode.match = .regex("(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])(?:(?:[a-zA-Z_]|[\\u00A8\\u00AA\\u00AD\\u00AF\\u00B2-\\u00B5\\u00B7-\\u00BA]|[\\u00BC-\\u00BE\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u00FF]|[\\u0100-\\u02FF\\u0370-\\u167F\\u1681-\\u180D\\u180F-\\u1DBF]|[\\u1E00-\\u1FFF]|[\\u200B-\\u200D\\u202A-\\u202E\\u203F-\\u2040\\u2054\\u2060-\\u206F]|[\\u2070-\\u20CF\\u2100-\\u218F\\u2460-\\u24FF\\u2776-\\u2793]|[\\u2C00-\\u2DFF\\u2E80-\\u2FFF]|[\\u3004-\\u3007\\u3021-\\u302F\\u3031-\\u303F\\u3040-\\uD7FF]|[\\uF900-\\uFD3D\\uFD40-\\uFDCF\\uFDF0-\\uFE1F\\uFE30-\\uFE44]|[\\uFE47-\\uFEFE\\uFF00-\\uFFFD])|\\d|[\\u0300-\\u036F\\u1DC0-\\u1DFF\\u20D0-\\u20FF\\uFE20-\\uFE2F])*\\s*:")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "_|0" as Any])
            mode.relevance = 0
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode(mode21),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode13),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode14),
        .mode(mode15),
        .mode(mode16),
        .mode(mode8),
        .mode(mode17),
        .mode(mode18),
        .mode(mode4),
    ]

    mode21.scope = .single("regexp")
    mode21.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("###\\/")
            mode.end = .regex("\\/###")
            mode.contains = [
                .mode(mode22),
                .mode(mode23),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("comment")
                    mode.begin = .regex("#(?!.*\\/###)")
                    mode.end = .regex("$")
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("##\\/")
            mode.end = .regex("\\/##")
            mode.contains = [
                .mode(mode22),
                .mode(mode23),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("comment")
                    mode.begin = .regex("#(?!.*\\/##)")
                    mode.end = .regex("$")
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#\\/")
            mode.end = .regex("\\/#")
            mode.contains = [
                .mode(mode22),
                .mode(mode23),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("comment")
                    mode.begin = .regex("#(?!.*\\/#)")
                    mode.end = .regex("$")
                    return mode
                }()),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\/[^\\s](?=[^/\\n]*\\/)")
            mode.end = .regex("\\/")
            mode.contains = [
                .mode(mode22),
                .mode(mode23),
            ]
            return mode
        }(),
    ]

    mode22.begin = .regex("\\\\[\\s\\S]")
    mode22.relevance = 0

    mode23.begin = .regex("\\[")
    mode23.end = .regex("\\]")
    mode23.relevance = 0
    mode23.contains = [
        .mode(mode22),
    ]

    mode24.match = .regex("\\s+")
    mode24.relevance = 0

    return lang
}

/// Register swift language
public extension HighlightJS {
    func registerSwift() {
        registerLanguage("swift", definition: swiftLanguage)
    }
}
