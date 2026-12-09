// Auto-generated from highlight.js
// Language: gams

import Foundation

/// gams language definition
public func gamsLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "abort acronym acronyms alias all and assign binary card diag display else eq file files for free ge gt if integer le loop lt maximizing minimizing model models ne negative no not option options or ord positive prod put putpage puttl repeat sameas semicont semiint smax smin solve sos1 sos2 sum system table then until using while xor yes" as Any, "literal": "eps inf na" as Any, "built_in": "abs arccos arcsin arctan arctan2 Beta betaReg binomial ceil centropy cos cosh cvPower div div0 eDist entropy errorf execSeed exp fact floor frac gamma gammaReg log logBeta logGamma log10 log2 mapVal max min mod ncpCM ncpF ncpVUpow ncpVUsin normal pi poly power randBinomial randLinear randTriangle round rPower sigmoid sign signPower sin sinh slexp sllog10 slrec sqexp sqlog10 sqr sqrec sqrt tan tanh trunc uniform uniformInt vcPower bool_and bool_eqv bool_imp bool_not bool_or bool_xor ifThen rel_eq rel_ge rel_gt rel_le rel_lt rel_ne gday gdow ghour gleap gmillisec gminute gmonth gsecond gyear jdate jnow jstart jtime errorLevel execError gamsRelease gamsVersion handleCollect handleDelete handleStatus handleSubmit heapFree heapLimit heapSize jobHandle jobKill jobStatus jobTerminate licenseLevel licenseStatus maxExecError sleep timeClose timeComp timeElapsed timeExec timeStart" as Any])

    lang.name = "GAMS"
    lang.aliases = ["gms"]
    lang.caseInsensitive = true
    lang.keywords = keywords1
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^\\$ontext")
            mode.end = .regex("^\\$offtext")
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
            mode.scope = .single("meta")
            mode.begin = .regex("^\\$[a-z0-9]+")
            mode.end = .regex("$")
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("keyword")
                    mode.begin = .regex("^\\$[a-z0-9]+")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^\\*")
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
        .mode(mode2),
        .mode(mode3),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "set sets parameter parameters variable variables scalar scalars equation equations"
            mode.end = .regex(";")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("comment")
                    mode.begin = .regex("^\\*")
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
                .mode(mode2),
                .mode(mode3),
                .mode(mode5),
                .mode(mode6),
                .mode(mode9),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "table"
            mode.end = .regex(";")
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "table"
                    mode.end = .regex("$")
                    mode.contains = [
                        .mode(mode9),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("comment")
                    mode.begin = .regex("^\\*")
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
                .mode(mode2),
                .mode(mode3),
                .mode(mode5),
                .mode(mode8),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.begin = .regex("^[a-z][a-z0-9_,\\-+' ()$]+\\.{2}")
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("^[a-z0-9_]+")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    return mode
                }()),
                .mode(mode10),
            ]
            return mode
        }()),
        .mode(mode8),
        .mode(mode10),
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

    mode3.scope = .single("string")
    mode3.begin = .regex("\"")
    mode3.end = .regex("\"")
    mode3.illegal = .regex("\\n")
    mode3.contains = [
        .mode(mode4),
    ]

    mode4.begin = .regex("\\\\[\\s\\S]")
    mode4.relevance = 0

    mode5.scope = .single("string")
    mode5.begin = .regex("'")
    mode5.end = .regex("'")
    mode5.illegal = .regex("\\n")
    mode5.contains = [
        .mode(mode4),
    ]

    mode6.begin = .regex("/")
    mode6.end = .regex("/")
    mode6.keywords = keywords1
    mode6.contains = [
        .mode(mode7),
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode5),
        .mode(mode8),
    ]

    mode7.scope = .single("comment")
    mode7.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }(),
    ]
    mode7.illegal = .regex("\\n")
    mode7.contains = [
        .mode(mode4),
    ]

    mode8.scope = .single("number")
    mode8.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
    mode8.relevance = 0

    mode9.begin = .regex("[a-z][a-z0-9_]*(\\([a-z0-9_, ]*\\))?[ \\t]+")
    mode9.excludeBegin = true
    mode9.end = .regex("$")
    mode9.endsWithParent = true
    mode9.contains = [
        .mode(mode7),
        .mode(mode6),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("[a-z0-9&#*=?@\\\\><:,()$\\[\\]_.{}!+%^-]+(?:[ ]+[a-z0-9&#*=?@\\\\><:,()$\\[\\]_.{}!+%^-]+)*")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode10.scope = .single("symbol")
    mode10.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("=[lgenxc]=")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$")
            return mode
        }(),
    ]

    return lang
}

/// Register gams language
public extension HighlightJS {
    func registerGams() {
        registerLanguage("gams", definition: gamsLanguage)
    }
}
