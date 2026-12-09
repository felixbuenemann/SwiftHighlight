// Auto-generated from highlight.js
// Language: perl

import Foundation

/// perl language definition
public func perlLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[\\w.]+" as Any, "keyword": "abs accept alarm and atan2 bind binmode bless break caller chdir chmod chomp chop chown chr chroot class close closedir connect continue cos crypt dbmclose dbmopen defined delete die do dump each else elsif endgrent endhostent endnetent endprotoent endpwent endservent eof eval exec exists exit exp fcntl field fileno flock for foreach fork format formline getc getgrent getgrgid getgrnam gethostbyaddr gethostbyname gethostent getlogin getnetbyaddr getnetbyname getnetent getpeername getpgrp getpriority getprotobyname getprotobynumber getprotoent getpwent getpwnam getpwuid getservbyname getservbyport getservent getsockname getsockopt given glob gmtime goto grep gt hex if index int ioctl join keys kill last lc lcfirst length link listen local localtime log lstat lt ma map method mkdir msgctl msgget msgrcv msgsnd my ne next no not oct open opendir or ord our pack package pipe pop pos print printf prototype push q|0 qq quotemeta qw qx rand read readdir readline readlink readpipe recv redo ref rename require reset return reverse rewinddir rindex rmdir say scalar seek seekdir select semctl semget semop send setgrent sethostent setnetent setpgrp setpriority setprotoent setpwent setservent setsockopt shift shmctl shmget shmread shmwrite shutdown sin sleep socket socketpair sort splice split sprintf sqrt srand stat state study sub substr symlink syscall sysopen sysread sysseek system syswrite tell telldir tie tied time times tr truncate uc ucfirst umask undef unless unlink unpack unshift untie until use utime values vec wait waitpid wantarray warn when while write x|0 xor y|0" as Any])

    lang.name = "Perl"
    lang.aliases = ["pl", "pm"]
    lang.keywords = keywords1
    lang.contains = [
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
    ]

    mode1.scope = .single("variable")
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\d")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("[$%@](?!\")(\\^\\w\\b|#\\w+(::\\w+)*|\\{\\w+\\}|\\w+(::\\w*)*)(?![A-Za-z])(?![@$%])")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("[$%@](?!\")[^\\s\\w{=]|\\$=")
            mode.relevance = 0
            return mode
        }(),
    ]
    mode1.contains = [
        .mode(mode2),
    ]

    mode2.scope = .single("attr")
    mode2.match = .regex("\\s+:\\s*\\w+(\\s*\\(.*?\\))?")

    mode3.scope = .single("comment")
    mode3.begin = .regex("#")
    mode3.end = .regex("$")
    mode3.contains = [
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

    mode4.scope = .single("comment")
    mode4.begin = .regex("^=\\w")
    mode4.end = .regex("=cut")
    mode4.contains = [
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
    mode4.endsWithParent = true

    mode5.begin = .regex("->\\{")
    mode5.end = .regex("\\}")
    mode5.contains = [
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .selfReference,
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
    ]

    mode6.scope = .single("string")
    mode6.contains = [
        .mode(mode7),
        .mode({
            let mode = Mode()
            mode.scope = .single("subst")
            mode.begin = .regex("[$@]\\{")
            mode.end = .regex("\\}")
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode1),
                .mode(mode3),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
                .mode(mode8),
                .mode(mode9),
                .mode(mode10),
                .mode(mode12),
                .mode(mode13),
                .mode(mode14),
            ]
            return mode
        }()),
        .mode(mode1),
    ]
    mode6.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("q[qwxr]?\\s*\\(")
            mode.end = .regex("\\)")
            mode.relevance = 5
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("q[qwxr]?\\s*\\[")
            mode.end = .regex("\\]")
            mode.relevance = 5
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("q[qwxr]?\\s*\\{")
            mode.end = .regex("\\}")
            mode.relevance = 5
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("q[qwxr]?\\s*\\|")
            mode.end = .regex("\\|")
            mode.relevance = 5
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("q[qwxr]?\\s*<")
            mode.end = .regex(">")
            mode.relevance = 5
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("qw\\s+q")
            mode.end = .regex("q")
            mode.relevance = 5
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.contains = [
                .mode(mode7),
            ]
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
            mode.contains = [
                .mode(mode7),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\{\\w+\\}")
            mode.relevance = 0
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("-?\\w+\\s*=>")
            mode.relevance = 0
            return mode
        }(),
    ]

    mode7.begin = .regex("\\\\[\\s\\S]")
    mode7.relevance = 0

    mode8.scope = .single("number")
    mode8.variants = [
        {
            let mode = Mode()
            mode.match = .regex("0?\\.[0-9][0-9_]+\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\bv?(0|[1-9][0-9_]*(\\.[0-9_]+)?|[1-9][0-9_]*)\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\b0[0-7][0-7_]*\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\b0x[0-9a-fA-F][0-9a-fA-F_]*\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\b0b[0-1][0-1_]*\\b")
            return mode
        }(),
    ]
    mode8.relevance = 0

    mode9.begin = .regex("(\\/\\/|!|!=|!==|%|%=|&|&&|&=|\\*|\\*=|\\+|\\+=|,|-|-=|/=|/|:|;|<<|<<=|<=|<|===|==|=|>>>=|>>=|>=|>>>|>>|>|\\?|\\[|\\{|\\(|\\^|\\^=|\\||\\|=|\\|\\||~|\\b(split|return|print|reverse|grep)\\b)\\s*")
    mode9.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "split return print reverse grep" as Any])
    mode9.relevance = 0
    mode9.contains = [
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.scope = .single("regexp")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:s|tr|y)(!|\\/|\\||\\?|'|\"|#)(?:\\\\.|[^\\\\\\/])*?\\1(?:\\\\.|[^\\\\\\/])*?\\1[dualxmsipngr]{0,12}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:s|tr|y)\\((?:\\\\.|[^\\\\\\/])*?\\)\\((?:\\\\.|[^\\\\\\/])*?\\)[dualxmsipngr]{0,12}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:s|tr|y)\\[(?:\\\\.|[^\\\\\\/])*?\\]\\[(?:\\\\.|[^\\\\\\/])*?\\][dualxmsipngr]{0,12}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:s|tr|y)\\{(?:\\\\.|[^\\\\\\/])*?\\}\\{(?:\\\\.|[^\\\\\\/])*?\\}[dualxmsipngr]{0,12}")
                    return mode
                }(),
            ]
            mode.relevance = 2
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("regexp")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("(m|qr)\\/\\/")
                    mode.relevance = 0
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:(?:m|qr)?)\\/(?:\\\\.|[^\\\\\\/])*?\\/[dualxmsipngr]{0,12}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:m|qr)(!|\\/|\\||\\?|'|\"|#)(?:\\\\.|[^\\\\\\/])*?\\1[dualxmsipngr]{0,12}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:m|qr)\\((?:\\\\.|[^\\\\\\/])*?\\)[dualxmsipngr]{0,12}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:m|qr)\\[(?:\\\\.|[^\\\\\\/])*?\\][dualxmsipngr]{0,12}")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("(?:m|qr)\\{(?:\\\\.|[^\\\\\\/])*?\\}[dualxmsipngr]{0,12}")
                    return mode
                }(),
            ]
            return mode
        }()),
    ]

    mode10.scope = .single("function")
    mode10.beginKeywords = "sub method"
    mode10.end = .regex("(\\s*\\(.*?\\))?[;{]")
    mode10.excludeEnd = true
    mode10.relevance = 5
    mode10.contains = [
        .mode(mode11),
        .mode(mode2),
    ]

    mode11.scope = .single("title")
    mode11.begin = .regex("[a-zA-Z]\\w*")
    mode11.relevance = 0

    mode12.scope = .single("class")
    mode12.beginKeywords = "class"
    mode12.end = .regex("[;{]")
    mode12.excludeEnd = true
    mode12.relevance = 5
    mode12.contains = [
        .mode(mode11),
        .mode(mode2),
        .mode(mode8),
    ]

    mode13.begin = .regex("-\\w\\b")
    mode13.relevance = 0

    mode14.begin = .regex("^__DATA__$")
    mode14.end = .regex("^__END__$")
    mode14.subLanguage = .single("mojolicious")
    mode14.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("^@@.*")
            mode.end = .regex("$")
            mode.scope = .single("comment")
            return mode
        }()),
    ]

    return lang
}

/// Register perl language
public extension HighlightJS {
    func registerPerl() {
        registerLanguage("perl", definition: perlLanguage)
    }
}
