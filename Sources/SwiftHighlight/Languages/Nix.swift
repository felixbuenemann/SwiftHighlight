// Auto-generated from highlight.js
// Language: nix

import Foundation

/// nix language definition
public func nixLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["assert", "else", "if", "in", "inherit", "let", "or", "rec", "then", "with"] as Any, "literal": ["true", "false", "null"] as Any, "built_in": ["abort", "baseNameOf", "builtins", "derivation", "derivationStrict", "dirOf", "fetchGit", "fetchMercurial", "fetchTarball", "fetchTree", "fromTOML", "import", "isNull", "map", "placeholder", "removeAttrs", "scopedImport", "throw", "toString"] as Any])

    lang.name = "Nix"
    lang.aliases = ["nixos"]
    lang.keywords = keywords1
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta.prompt")
            mode.match = .regex("^nix-repl>(?=\\s)")
            mode.relevance = 10
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.beforeMatch = .regex("\\s+")
            mode.begin = .regex(":([a-z]+|\\?)")
            return mode
        }()),
    ]

    mode1.scope = .single("number")
    mode1.match = .regex("\\b\\d+(\\.\\d+)?(?!-)")
    mode1.relevance = 0

    mode2.scope = .single("comment")
    mode2.begin = .regex("#")
    mode2.end = .regex("$")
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

    mode3.scope = .single("comment")
    mode3.begin = .regex("/\\*")
    mode3.end = .regex("\\*/")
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
    mode4.begin = .regex("\\/\\*\\*(?!\\/)")
    mode4.end = .regex("\\*\\/")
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
    mode4.subLanguage = .single("markdown")
    mode4.relevance = 0

    mode5.scope = .single("built_in")
    mode5.match = .regex("(?:builtins\\.abort|builtins\\.add|builtins\\.addDrvOutputDependencies|builtins\\.addErrorContext|builtins\\.all|builtins\\.any|builtins\\.appendContext|builtins\\.attrNames|builtins\\.attrValues|builtins\\.baseNameOf|builtins\\.bitAnd|builtins\\.bitOr|builtins\\.bitXor|builtins\\.break|builtins\\.builtins|builtins\\.catAttrs|builtins\\.ceil|builtins\\.compareVersions|builtins\\.concatLists|builtins\\.concatMap|builtins\\.concatStringsSep|builtins\\.convertHash|builtins\\.currentSystem|builtins\\.currentTime|builtins\\.deepSeq|builtins\\.derivation|builtins\\.derivationStrict|builtins\\.dirOf|builtins\\.div|builtins\\.elem|builtins\\.elemAt|builtins\\.false|builtins\\.fetchGit|builtins\\.fetchMercurial|builtins\\.fetchTarball|builtins\\.fetchTree|builtins\\.fetchurl|builtins\\.filter|builtins\\.filterSource|builtins\\.findFile|builtins\\.flakeRefToString|builtins\\.floor|builtins\\.foldl'|builtins\\.fromJSON|builtins\\.fromTOML|builtins\\.functionArgs|builtins\\.genList|builtins\\.genericClosure|builtins\\.getAttr|builtins\\.getContext|builtins\\.getEnv|builtins\\.getFlake|builtins\\.groupBy|builtins\\.hasAttr|builtins\\.hasContext|builtins\\.hashFile|builtins\\.hashString|builtins\\.head|builtins\\.import|builtins\\.intersectAttrs|builtins\\.isAttrs|builtins\\.isBool|builtins\\.isFloat|builtins\\.isFunction|builtins\\.isInt|builtins\\.isList|builtins\\.isNull|builtins\\.isPath|builtins\\.isString|builtins\\.langVersion|builtins\\.length|builtins\\.lessThan|builtins\\.listToAttrs|builtins\\.map|builtins\\.mapAttrs|builtins\\.match|builtins\\.mul|builtins\\.nixPath|builtins\\.nixVersion|builtins\\.null|builtins\\.parseDrvName|builtins\\.parseFlakeRef|builtins\\.partition|builtins\\.path|builtins\\.pathExists|builtins\\.placeholder|builtins\\.readDir|builtins\\.readFile|builtins\\.readFileType|builtins\\.removeAttrs|builtins\\.replaceStrings|builtins\\.scopedImport|builtins\\.seq|builtins\\.sort|builtins\\.split|builtins\\.splitVersion|builtins\\.storeDir|builtins\\.storePath|builtins\\.stringLength|builtins\\.sub|builtins\\.substring|builtins\\.tail|builtins\\.throw|builtins\\.toFile|builtins\\.toJSON|builtins\\.toPath|builtins\\.toString|builtins\\.toXML|builtins\\.trace|builtins\\.traceVerbose|builtins\\.true|builtins\\.tryEval|builtins\\.typeOf|builtins\\.unsafeDiscardOutputDependency|builtins\\.unsafeDiscardStringContext|builtins\\.unsafeGetAttrPos|builtins\\.warn|builtins\\.zipAttrsWith)")
    mode5.relevance = 10

    mode6.scope = .single("string")
    mode6.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("''")
            mode.end = .regex("''")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.match = .regex("''\\$")
                    return mode
                }()),
                .mode(mode7),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.match = .regex("'''")
                    return mode
                }()),
                .mode(mode14),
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
                    mode.scope = .single("char.escape")
                    mode.match = .regex("\\\\\\$")
                    return mode
                }()),
                .mode(mode7),
                .mode(mode14),
            ]
            return mode
        }(),
    ]

    mode7.scope = .single("subst")
    mode7.begin = .regex("\\$\\{")
    mode7.end = .regex("\\}")
    mode7.keywords = keywords1
    mode7.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
    ]

    mode8.scope = .single("symbol")
    mode8.match = .regex("<[A-Za-z_][A-Za-z0-9_'-]*(\\/[A-Za-z_][A-Za-z0-9_'-]*)*>")

    mode9.scope = .single("symbol")
    mode9.match = .regex("(\\.\\.|\\.|~)?\\/([A-Za-z0-9_\\+\\.-]+)?(\\/[A-Za-z0-9_\\+\\.-]+)*(?=[\\s;])")

    mode10.scope = .single("params")
    mode10.match = .regex("[A-Za-z_][A-Za-z0-9_'-]*\\s*:(?=\\s)")

    mode11.beforeMatch = .regex("(^|\\{|;)\\s*")
    mode11.begin = .regex("[A-Za-z_][A-Za-z0-9_'-]*(\\.[A-Za-z_][A-Za-z0-9_'-]*)*\\s*=(?!=)")
    mode11.returnBegin = true
    mode11.relevance = 0
    mode11.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("attr")
            mode.match = .regex("[A-Za-z_][A-Za-z0-9_'-]*(\\.[A-Za-z_][A-Za-z0-9_'-]*)*(?=\\s*=)")
            mode.relevance = 0.2
            return mode
        }()),
    ]

    mode12.variants = [
        {
            let mode = Mode()
            mode.scope = .single("operator")
            mode.beforeMatch = .regex("\\s")
            mode.begin = .regex("-(?!>)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .array([.regex("\\b\\d+(\\.\\d+)?"), .regex("-"), .regex("(?!>)")])
            mode.beginScope = .multi([1: "number", 2: "operator"])
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .array([.regex("(?:==|=|\\+\\+|\\+|<=|<\\||<|>=|>|->|//|/|!=|!|\\|\\||\\|>|\\?|\\*|&&)"), .regex("-"), .regex("(?!>)")])
            mode.beginScope = .multi([1: "operator", 2: "operator"])
            return mode
        }(),
    ]
    mode12.relevance = 0

    mode13.scope = .single("operator")
    mode13.match = .regex("(?:==|=|\\+\\+|\\+|<=|<\\||<|>=|>|->|//|/|!=|!|\\|\\||\\|>|\\?|\\*|&&)(?!-)")
    mode13.relevance = 0

    mode14.scope = .single("char.escape")
    mode14.match = .regex("\\\\(?!\\$).")

    return lang
}

/// Register nix language
public extension HighlightJS {
    func registerNix() {
        registerLanguage("nix", definition: nixLanguage)
    }
}
