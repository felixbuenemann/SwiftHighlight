// Auto-generated from highlight.js
// Language: tcl

import Foundation

/// tcl language definition
public func tclLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()

    lang.name = "Tcl"
    lang.aliases = ["tk"]
    lang.keywords = .grouped(["$pattern": "[a-zA-Z_]\\w*(::\\w+)*" as Any, "keyword": ["after", "append", "apply", "array", "auto_execok", "auto_import", "auto_load", "auto_mkindex", "auto_mkindex_old", "auto_qualify", "auto_reset", "bgerror", "binary", "break", "callback", "catch", "cd", "chan", "classvariable", "clock", "close", "concat", "const", "continue", "coroinject", "coroprobe", "coroutine", "dde", "dict", "encoding", "eof", "error", "eval", "exec", "exit", "expr", "fblocked", "fconfigure", "fcopy", "file", "fileevent", "filename", "flush", "for", "foreach", "foreachLine", "format", "fpclassify", "gets", "glob", "global", "history", "http", "if", "incr", "info", "interp", "join", "lappend|10", "lassign|10", "ledit", "lindex|10", "link", "linsert|10", "list", "llength|10", "lmap", "load", "lpop", "lrange|10", "lremove", "lrepeat|10", "lreplace|10", "lreverse|10", "lsearch|10", "lseq", "lset|10", "lsort|10", "mathfunc", "mathop", "memory", "msgcat", "my", "myclass", "mymethod", "namespace", "next", "nextto", "oo::abstract", "oo::class", "oo::configurable", "oo::copy", "oo::define", "oo::objdefine", "oo::object", "oo::singleton", "open", "package", "parray", "pid", "pkg::create", "pkg_mkIndex", "platform", "platform::shell", "proc", "puts", "pwd", "read", "readFile", "refchan", "regexp", "registry", "regsub|10", "rename", "return", "safe", "scan", "seek", "self", "set", "socket", "source", "split", "string", "subst", "switch", "tailcall", "tcl::prefix", "tcl::process", "tcl_endOfWord", "tcl_findLibrary", "tcl_startOfNextWord", "tcl_startOfPreviousWord", "tcl_wordBreakAfter", "tcl_wordBreakBefore", "tcltest", "tclvars", "tell", "throw", "time", "timerate", "tm", "trace", "try", "unknown", "unload", "unset", "update", "uplevel", "upvar", "variable", "vwait", "while", "writeFile", "yield", "yieldto", "zipfs", "zlib"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex(";[ \\t]*#")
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
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^[ \\t]*#")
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
        .mode({
            let mode = Mode()
            mode.beginKeywords = "proc"
            mode.end = .regex("[\\{]")
            mode.excludeEnd = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[ \\t\\n\\r]+(::)?[a-zA-Z_]((::)?[a-zA-Z0-9_])*")
                    mode.end = .regex("[ \\t\\n\\r]")
                    mode.endsWithParent = true
                    mode.excludeEnd = true
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("\\$(?:::)?[a-zA-Z_][a-zA-Z0-9_]*(::[a-zA-Z_][a-zA-Z0-9_]*)*")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\$\\{(::)?[a-zA-Z_]((::)?[a-zA-Z0-9_])*")
                    mode.end = .regex("\\}")
                    mode.contains = [
                        .mode(mode1),
                    ]
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.contains = [
                .mode(mode2),
            ]
            mode.variants = [
                {
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"")
                    mode.contains = [
                        .mode(mode2),
                    ]
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode1),
    ]

    mode1.scope = .single("number")
    mode1.variants = [
        {
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\b(0b[01]+)")
            mode.relevance = 0
            return mode
        }(),
        {
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            mode.relevance = 0
            return mode
        }(),
    ]

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    return lang
}

/// Register tcl language
public extension HighlightJS {
    func registerTcl() {
        registerLanguage("tcl", definition: tclLanguage)
    }
}
