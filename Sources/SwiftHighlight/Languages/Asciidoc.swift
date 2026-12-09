// Auto-generated from highlight.js
// Language: asciidoc

import Foundation

/// asciidoc language definition
public func asciidocLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "AsciiDoc"
    lang.aliases = ["adoc"]
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^/{4,}\\n")
            mode.end = .regex("\\n/{4,}$")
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
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^//")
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
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("^\\.\\w.*$")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^[=\\*]{4,}\\n")
            mode.end = .regex("\\n^[=\\*]{4,}$")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("section")
            mode.relevance = 10
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("^(={1,6})[ \t].+?([ \t]\\1)?$")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("^[^\\[\\]\\n]+?\\n[=\\-~\\^\\+]{2,}$")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^:.+?:")
            mode.end = .regex("\\s")
            mode.excludeEnd = true
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^\\[.+?\\]$")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("quote")
            mode.begin = .regex("^_{4,}\\n")
            mode.end = .regex("\\n_{4,}$")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("code")
            mode.begin = .regex("^[\\-\\.]{4,}\\n")
            mode.end = .regex("\\n[\\-\\.]{4,}$")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^\\+{4,}\\n")
            mode.end = .regex("\\n\\+{4,}$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("<")
                    mode.end = .regex(">")
                    mode.subLanguage = .single("xml")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("bullet")
            mode.begin = .regex("^(\\*+|-+|\\.+|[^\\n]+?::)\\s+")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("^(NOTE|TIP|IMPORTANT|WARNING|CAUTION):\\s+")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[*_`]")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\\\\\*{2}[^\\n]*?\\*{2}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\\\_{2}[^\\n]*_{2}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\\\`{2}[^\\n]*`{2}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[\\:;}][*_`](?![*_`])")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("strong")
            mode.begin = .regex("\\*{2}([^\\n]+?)\\*{2}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("strong")
            mode.begin = .regex("\\*\\*((\\*(?!\\*)|\\\\[^\\n]|[^*\\n\\\\])+\\n)+(\\*(?!\\*)|\\\\[^\\n]|[^*\\n\\\\])*\\*\\*")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("strong")
            mode.begin = .regex("\\B\\*(\\S|\\S[^\\n]*?\\S)\\*(?!\\w)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("strong")
            mode.begin = .regex("\\*[^\\s]([^\\n]+\\n)+([^\\n]+)\\*")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("emphasis")
            mode.begin = .regex("_{2}([^\\n]+?)_{2}")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("emphasis")
            mode.begin = .regex("__((_(?!_)|\\\\[^\\n]|[^_\\n\\\\])+\\n)+(_(?!_)|\\\\[^\\n]|[^_\\n\\\\])*__")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("emphasis")
            mode.begin = .regex("\\b_(\\S|\\S[^\\n]*?\\S)_(?!\\w)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("emphasis")
            mode.begin = .regex("_[^\\s]([^\\n]+\\n)+([^\\n]+)_")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("emphasis")
            mode.begin = .regex("\\B'(?!['\\s])")
            mode.end = .regex("(\\n{2}|')")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\\\'\\w")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("``.+?''")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("`.+?'")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("code")
            mode.begin = .regex("`{2}")
            mode.end = .regex("(\\n{2}|`{2})")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("code")
            mode.begin = .regex("(`.+?`|\\+.+?\\+)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("code")
            mode.begin = .regex("^[ \\t]")
            mode.end = .regex("$")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^'{3,}[ \\t]*$")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(link:)?(http|https|ftp|file|irc|image:?):\\S+?\\[[^\\[]*?\\]")
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("(link|image:?):")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("link")
                    mode.begin = .regex("\\w")
                    mode.end = .regex("[^\\[]+")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("\\[")
                    mode.end = .regex("\\]")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.relevance = 0
                    return mode
                }()),
            ]
            mode.relevance = 10
            return mode
        }()),
    ]

    return lang
}

/// Register asciidoc language
public extension HighlightJS {
    func registerAsciidoc() {
        registerLanguage("asciidoc", definition: asciidocLanguage)
    }
}
