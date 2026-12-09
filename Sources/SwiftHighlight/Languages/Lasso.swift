// Auto-generated from highlight.js
// Language: lasso

import Foundation

/// lasso language definition
public func lassoLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[a-zA-Z_][\\w.]*|&[lg]t;" as Any, "literal": "true false none minimal full all void and or not bw nbw ew new cn ncn lt lte gt gte eq neq rx nrx ft" as Any, "built_in": "array date decimal duration integer map pair string tag xml null boolean bytes keyword list locale queue set stack staticarray local var variable global data self inherited currentcapture givenblock" as Any, "keyword": "cache database_names database_schemanames database_tablenames define_tag define_type email_batch encode_set html_comment handle handle_error header if inline iterate ljax_target link link_currentaction link_currentgroup link_currentrecord link_detail link_firstgroup link_firstrecord link_lastgroup link_lastrecord link_nextgroup link_nextrecord link_prevgroup link_prevrecord log loop namespace_using output_none portal private protect records referer referrer repeating resultset rows search_args search_arguments select sort_args sort_arguments thread_atomic value_list while abort case else fail_if fail_ifnot fail if_empty if_false if_null if_true loop_abort loop_continue loop_count params params_up return return_value run_children soap_definetag soap_lastrequest soap_lastresponse tag_name ascending average by define descending do equals frozen group handle_failure import in into join let match max min on order parent protected provide public require returnhome skip split_thread sum take thread to trait type where with yield yieldhome" as Any])

    lang.name = "Lasso"
    lang.aliases = ["ls", "lassoscript"]
    lang.caseInsensitive = true
    lang.keywords = keywords1
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("\\]|\\?>")
            mode.relevance = 0
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("\\[|<\\?(lasso(script)?|=)")
                mode.returnEnd = true
                mode.relevance = 0
                mode.contains = [
                    .mode(mode1),
                ]
                return mode
            }()
            return mode
        }()),
        .mode(mode2),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("\\[no_square_brackets")
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("\\[/no_square_brackets\\]")
                mode.keywords = keywords1
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.scope = .single("meta")
                        mode.begin = .regex("\\]|\\?>")
                        mode.relevance = 0
                        mode.starts = {
                            let mode = Mode()
                            mode.end = .regex("\\[noprocess\\]|<\\?(lasso(script)?|=)")
                            mode.returnEnd = true
                            mode.contains = [
                                .mode(mode1),
                            ]
                            return mode
                        }()
                        return mode
                    }()),
                    .mode(mode2),
                    .mode(mode3),
                    .mode(mode4),
                    .mode(mode5),
                    .mode(mode6),
                    .mode(mode7),
                    .mode(mode9),
                    .mode(mode10),
                    .mode(mode11),
                    .mode(mode12),
                    .mode(mode13),
                    .mode(mode14),
                    .mode(mode15),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("\\[")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#!")
            mode.end = .regex("lasso9$")
            mode.relevance = 10
            return mode
        }()),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
    ]

    mode1.scope = .single("comment")
    mode1.begin = .regex("<!--")
    mode1.end = .regex("-->")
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
    mode1.relevance = 0

    mode2.scope = .single("meta")
    mode2.begin = .regex("\\[noprocess\\]")
    mode2.starts = {
        let mode = Mode()
        mode.end = .regex("\\[/noprocess\\]")
        mode.returnEnd = true
        mode.contains = [
            .mode(mode1),
        ]
        return mode
    }()

    mode3.scope = .single("meta")
    mode3.begin = .regex("\\[/noprocess|<\\?(lasso(script)?|=)")

    mode4.scope = .single("comment")
    mode4.begin = .regex("//")
    mode4.end = .regex("$")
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

    mode5.scope = .single("comment")
    mode5.begin = .regex("/\\*")
    mode5.end = .regex("\\*/")
    mode5.contains = [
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

    mode6.scope = .single("number")
    mode6.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)|(-?infinity|NaN)\\b")
    mode6.relevance = 0

    mode7.scope = .single("string")
    mode7.begin = .regex("'")
    mode7.end = .regex("'")
    mode7.contains = [
        .mode(mode8),
    ]

    mode8.begin = .regex("\\\\[\\s\\S]")
    mode8.relevance = 0

    mode9.scope = .single("string")
    mode9.begin = .regex("\"")
    mode9.end = .regex("\"")
    mode9.contains = [
        .mode(mode8),
    ]

    mode10.scope = .single("string")
    mode10.begin = .regex("`")
    mode10.end = .regex("`")

    mode11.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("[#$][a-zA-Z_][\\w.]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#")
            mode.end = .regex("\\d+")
            mode.illegal = .regex("\\W")
            return mode
        }(),
    ]

    mode12.scope = .single("type")
    mode12.begin = .regex("::\\s*")
    mode12.end = .regex("[a-zA-Z_][\\w.]*")
    mode12.illegal = .regex("\\W")

    mode13.scope = .single("params")
    mode13.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("-(?!infinity)[a-zA-Z_][\\w.]*")
            mode.relevance = 0
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(\\.\\.\\.)")
            return mode
        }(),
    ]

    mode14.begin = .regex("(->|\\.)\\s*")
    mode14.relevance = 0
    mode14.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("'[a-zA-Z_][\\w.]*'")
            return mode
        }()),
    ]

    mode15.scope = .single("class")
    mode15.beginKeywords = "define"
    mode15.returnEnd = true
    mode15.end = .regex("\\(|=>")
    mode15.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("[a-zA-Z_][\\w.]*(=(?!>))?|[-+*/%](?!>)")
            mode.relevance = 0
            return mode
        }()),
    ]

    return lang
}

/// Register lasso language
public extension HighlightJS {
    func registerLasso() {
        registerLanguage("lasso", definition: lassoLanguage)
    }
}
