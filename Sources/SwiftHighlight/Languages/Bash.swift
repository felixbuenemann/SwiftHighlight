// Auto-generated from highlight.js
// Language: bash

import Foundation

/// bash language definition
public func bashLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()

    lang.name = "Bash"
    lang.aliases = ["sh", "zsh"]
    lang.keywords = .grouped(["$pattern": "\\b[a-z][a-z0-9._-]+\\b" as Any, "keyword": ["if", "then", "else", "elif", "fi", "time", "for", "while", "until", "in", "do", "done", "case", "esac", "coproc", "function", "select"] as Any, "literal": ["true", "false"] as Any, "built_in": ["break", "cd", "continue", "eval", "exec", "exit", "export", "getopts", "hash", "pwd", "readonly", "return", "shift", "test", "times", "trap", "umask", "unset", "alias", "bind", "builtin", "caller", "command", "declare", "echo", "enable", "help", "let", "local", "logout", "mapfile", "printf", "read", "readarray", "source", "sudo", "type", "typeset", "ulimit", "unalias", "set", "shopt", "autoload", "bg", "bindkey", "bye", "cap", "chdir", "clone", "comparguments", "compcall", "compctl", "compdescribe", "compfiles", "compgroups", "compquote", "comptags", "comptry", "compvalues", "dirs", "disable", "disown", "echotc", "echoti", "emulate", "fc", "fg", "float", "functions", "getcap", "getln", "history", "integer", "jobs", "kill", "limit", "log", "noglob", "popd", "print", "pushd", "pushln", "rehash", "sched", "setcap", "setopt", "stat", "suspend", "ttyctl", "unfunction", "unhash", "unlimit", "unsetopt", "vared", "wait", "whence", "where", "which", "zcompile", "zformat", "zftp", "zle", "zmodload", "zparseopts", "zprof", "zpty", "zregexparse", "zsocket", "zstyle", "ztcp", "chcon", "chgrp", "chown", "chmod", "cp", "dd", "df", "dir", "dircolors", "ln", "ls", "mkdir", "mkfifo", "mknod", "mktemp", "mv", "realpath", "rm", "rmdir", "shred", "sync", "touch", "truncate", "vdir", "b2sum", "base32", "base64", "cat", "cksum", "comm", "csplit", "cut", "expand", "fmt", "fold", "head", "join", "md5sum", "nl", "numfmt", "od", "paste", "ptx", "pr", "sha1sum", "sha224sum", "sha256sum", "sha384sum", "sha512sum", "shuf", "sort", "split", "sum", "tac", "tail", "tr", "tsort", "unexpand", "uniq", "wc", "arch", "basename", "chroot", "date", "dirname", "du", "env", "expr", "factor", "groups", "hostid", "id", "link", "logname", "nice", "nohup", "nproc", "pathchk", "pinky", "printenv", "readlink", "runcon", "seq", "sleep", "stdbuf", "stty", "tee", "timeout", "tty", "uname", "unlink", "uptime", "users", "who", "whoami", "yes"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#![ ]*\\/.*\\b(fish|bash|zsh|sh|csh|ksh|tcsh|dash|scsh)\\b.*")
            mode.end = .regex("$")
            mode.relevance = 10
            mode.onBegin = GrammarCallbacks.shebang
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#![ ]*\\/")
            mode.end = .regex("$")
            mode.relevance = 0
            mode.onBegin = GrammarCallbacks.shebang
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.begin = .regex("\\w[\\w\\d_]*\\s*\\(\\s*\\)\\s*\\{")
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("\\w[\\w\\d_]*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\$?\\(\\(")
            mode.end = .regex("\\)\\)")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\d+#[0-9a-f]+")
                    mode.scope = .single("number")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("number")
                    mode.begin = .regex("\\b\\d+(\\.\\d+)?")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode1),
            ]
            return mode
        }()),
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
            mode.onBegin = GrammarCallbacks.bashComment
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\s"), .regex("-{1,2}[\\w-]+")])
            mode.scope = .multi([2: "attr"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("<<-?\\s*(?=\\w+)")
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.begin = .regex("(\\w+)")
                        mode.end = .regex("(\\w+)")
                        mode.scope = .single("string")
                        mode.onBegin = GrammarCallbacks.captureDelimiter
                        mode.onEnd = GrammarCallbacks.matchDelimiter
                        return mode
                    }()),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("(\\/[a-z._-]+)+")
            return mode
        }()),
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\\\\"")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\\\'")
            return mode
        }()),
        .mode(mode1),
    ]

    mode1.scope = .single("variable")
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$[\\w\\d#@][\\w\\d_]*(?![\\w\\d])(?![$])")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\{")
            mode.end = .regex("\\}")
            mode.contains = [
                .selfReference,
                .mode({
                    let mode = Mode()
                    mode.begin = .regex(":-")
                    mode.contains = [
                        .mode(mode1),
                    ]
                    return mode
                }()),
            ]
            return mode
        }(),
    ]

    mode2.scope = .single("string")
    mode2.begin = .regex("\"")
    mode2.end = .regex("\"")
    mode2.contains = [
        .mode(mode3),
        .mode(mode1),
        .mode({
            let mode = Mode()
            mode.scope = .single("subst")
            mode.begin = .regex("\\$\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode(mode3),
                .mode(mode2),
            ]
            return mode
        }()),
    ]

    mode3.begin = .regex("\\\\[\\s\\S]")
    mode3.relevance = 0

    return lang
}

/// Register bash language
public extension HighlightJS {
    func registerBash() {
        registerLanguage("bash", definition: bashLanguage)
    }
}
