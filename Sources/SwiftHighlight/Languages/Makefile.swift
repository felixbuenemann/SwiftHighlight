// Auto-generated from highlight.js
// Language: makefile

import Foundation

/// makefile language definition
public func makefileLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()

    lang.name = "Makefile"
    lang.aliases = ["mk", "mak", "make"]
    lang.keywords = .grouped(["$pattern": "[\\w-]+" as Any, "keyword": "define endef undefine ifdef ifndef ifeq ifneq else endif include -include sinclude override export unexport private vpath" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("#")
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
        }()),
        .mode(mode1),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.begin = .regex("\\$\\([\\w-]+\\s")
            mode.end = .regex("\\)")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "built_in": "subst patsubst strip findstring filter filter-out sort word wordlist firstword lastword dir notdir suffix basename addsuffix addprefix join wildcard realpath abspath error warning shell origin flavor foreach if or and call eval file value" as Any])
            mode.contains = [
                .mode(mode1),
                .mode(mode3),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^[a-zA-Z_]\\w*\\s*(?=[\\:+?]?=)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^\\.PHONY:")
            mode.end = .regex("$")
            mode.keywords = .grouped(["$pattern": "[\\.\\w]+" as Any, "keyword": ".PHONY" as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("section")
            mode.begin = .regex("^[^\\s]+:")
            mode.end = .regex("$")
            mode.contains = [
                .mode(mode1),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("variable")
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\([a-zA-Z_]\\w*\\)")
            mode.contains = [
                .mode(mode2),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$[@%<?\\^\\+\\*]")
            return mode
        }(),
    ]

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    mode3.scope = .single("string")
    mode3.begin = .regex("\"")
    mode3.end = .regex("\"")
    mode3.contains = [
        .mode(mode2),
        .mode(mode1),
    ]

    return lang
}

/// Register makefile language
public extension HighlightJS {
    func registerMakefile() {
        registerLanguage("makefile", definition: makefileLanguage)
    }
}
