// Auto-generated from highlight.js
// Language: sql

import Foundation

/// sql language definition
public func sqlLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "SQL"
    lang.caseInsensitive = true
    lang.illegal = .regex("[{}]|<\\/")
    lang.keywords = .grouped(["$pattern": "\\b[\\w\\.]+" as Any, "keyword": ["all", "allocate", "alter", "and", "any", "are", "array", "array_max_cardinality", "as|0", "asensitive", "asymmetric", "at|0", "atomic", "authorization", "begin", "begin_frame", "begin_partition", "between", "both", "by|0", "call", "called", "cardinality", "cascaded", "case", "char_length", "character_length", "check", "classifier", "close", "collate", "collect", "column", "commit", "condition", "connect", "constraint", "contains", "convert", "copy", "corresponding", "create", "cross", "cube", "current", "current_row", "cursor", "cycle", "day", "deallocate", "declare", "default", "define", "delete", "describe", "deterministic", "disconnect", "distinct", "double", "drop", "dynamic", "each", "else", "empty", "end", "end_frame", "end_partition", "end-exec", "equals", "escape", "every", "except", "exec", "execute", "exists", "external", "fetch", "filter", "for", "foreign", "frame_row", "free", "from", "full", "function", "fusion", "get", "global", "grant", "group", "grouping", "groups", "having", "hold", "hour", "identity", "in|0", "indicator", "initial", "inner", "inout", "insensitive", "insert", "intersect", "intersection", "into", "is|0", "join", "language", "large", "lateral", "leading", "left", "like", "like_regex", "local", "match", "match_number", "match_recognize", "matches", "member", "merge", "method", "minute", "modifies", "module", "month", "multiset", "natural", "new", "no|0", "none", "normalize", "not", "null", "octet_length", "occurrences_regex", "of|0", "offset", "old", "omit", "on|0", "one", "only", "open", "or|0", "order", "out", "outer", "over", "overlaps", "overlay", "parameter", "partition", "pattern", "per", "percent", "period", "portion", "precedes", "precision", "prepare", "primary", "procedure", "ptf", "range", "reads", "recursive", "ref", "references", "referencing", "release", "result", "return", "returns", "revoke", "right", "rollback", "rollup", "rows", "running", "savepoint", "scope", "scroll", "search", "second", "seek", "select", "sensitive", "set", "show", "similar", "skip", "some", "specific", "specifictype", "sql", "sqlexception", "sqlstate", "sqlwarning", "start", "static", "submultiset", "subset", "succeeds", "symmetric", "system", "table", "tablesample", "then", "timezone_hour", "timezone_minute", "to|0", "trailing", "translation", "trigger", "truncate", "uescape", "union", "unique", "update", "user", "using", "value", "values", "versioning", "when", "whenever", "where", "window", "with", "within", "without", "year", "add", "asc", "collation", "desc", "final", "first", "last", "view"] as Any, "literal": ["true", "false", "unknown"] as Any, "type": ["bigint", "binary", "blob", "boolean", "char", "character", "clob", "date", "dec", "decfloat", "decimal", "float", "int", "integer", "interval", "nchar", "nclob", "national", "numeric", "real", "row", "smallint", "time", "timestamp", "varchar", "varying", "varbinary"] as Any, "built_in": ["current_catalog", "current_date", "current_default_transform_group", "current_path", "current_role", "current_schema", "current_transform_group_for_type", "current_user", "session_user", "system_time", "system_user", "current_time", "localtime", "current_timestamp", "localtimestamp"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("type")
            mode.match = .regex("\\b(?:double\\s+precision|large\\s+object|with\\s+timezone|without\\s+timezone)\\b")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.match = .regex("\\b(?:create\\s+table|insert\\s+into|primary\\s+key|foreign\\s+key|not\\s+null|alter\\s+table|add\\s+constraint|grouping\\s+sets|on\\s+overflow|character\\s+set|respect\\s+nulls|ignore\\s+nulls|nulls\\s+first|nulls\\s+last|depth\\s+first|breadth\\s+first)\\b")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .regex("\\b(?:abs|acos|array_agg|asin|atan|avg|cast|ceil|ceiling|coalesce|corr|cos|cosh|count|covar_pop|covar_samp|cume_dist|dense_rank|deref|element|exp|extract|first_value|floor|json_array|json_arrayagg|json_exists|json_object|json_objectagg|json_query|json_table|json_table_primitive|json_value|lag|last_value|lead|listagg|ln|log|log10|lower|max|min|mod|nth_value|ntile|nullif|percent_rank|percentile_cont|percentile_disc|position|position_regex|power|rank|regr_avgx|regr_avgy|regr_count|regr_intercept|regr_r2|regr_slope|regr_sxx|regr_sxy|regr_syy|row_number|sin|sinh|sqrt|stddev_pop|stddev_samp|substring|substring_regex|sum|tan|tanh|translate|translate_regex|treat|trim|trim_array|unnest|upper|value_of|var_pop|var_samp|width_bucket)\\s*\\(")
            mode.relevance = 0
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "built_in": ["abs", "acos", "array_agg", "asin", "atan", "avg", "cast", "ceil", "ceiling", "coalesce", "corr", "cos", "cosh", "count", "covar_pop", "covar_samp", "cume_dist", "dense_rank", "deref", "element", "exp", "extract", "first_value", "floor", "json_array", "json_arrayagg", "json_exists", "json_object", "json_objectagg", "json_query", "json_table", "json_table_primitive", "json_value", "lag", "last_value", "lead", "listagg", "ln", "log", "log10", "lower", "max", "min", "mod", "nth_value", "ntile", "nullif", "percent_rank", "percentile_cont", "percentile_disc", "position", "position_regex", "power", "rank", "regr_avgx", "regr_avgy", "regr_count", "regr_intercept", "regr_r2", "regr_slope", "regr_sxx", "regr_sxy", "regr_syy", "row_number", "sin", "sinh", "sqrt", "stddev_pop", "stddev_samp", "substring", "substring_regex", "sum", "tan", "tanh", "translate", "translate_regex", "treat", "trim", "trim_array", "unnest", "upper", "value_of", "var_pop", "var_samp", "width_bucket"] as Any])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.match = .regex("@[a-z0-9][a-z0-9_]*")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("'")
                    mode.end = .regex("'")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.match = .regex("''")
                            return mode
                        }()),
                    ]
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.match = .regex("\"\"")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*")
            mode.end = .regex("\\*/")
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
            mode.begin = .regex("--")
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
            mode.scope = .single("operator")
            mode.match = .regex("[-+*/=%^~]|&&?|\\|\\|?|!=?|<(?:=>?|<|>)?|>[>=]?")
            mode.relevance = 0
            return mode
        }()),
    ]

    return lang
}

/// Register sql language
public extension HighlightJS {
    func registerSql() {
        registerLanguage("sql", definition: sqlLanguage)
    }
}
