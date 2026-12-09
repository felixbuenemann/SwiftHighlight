// Auto-generated from highlight.js
// Language: crmsh

import Foundation

/// crmsh language definition
public func crmshLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "crmsh"
    lang.aliases = ["crm", "pcmk"]
    lang.caseInsensitive = true
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "params meta operations op rule attributes utilization read write deny defined not_defined in_range date spec in ref reference attribute type xpath version and or lt gt tag lte gte eq ne \\ number string" as Any, "literal": "Master Started Slave Stopped start promote demote stop monitor true false" as Any])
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
        .mode({
            let mode = Mode()
            mode.beginKeywords = "node"
            mode.starts = {
                let mode = Mode()
                mode.end = .regex("\\s*([\\w_-]+:)?")
                mode.starts = {
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.end = .regex("\\s*[\\$\\w_][\\w_-]*")
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "primitive rsc_template"
            mode.starts = {
                let mode = Mode()
                mode.scope = .single("title")
                mode.end = .regex("\\s*[\\$\\w_][\\w_-]*")
                mode.starts = {
                    let mode = Mode()
                    mode.end = .regex("\\s*@?[\\w_][\\w_\\.:-]*")
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\b(group|clone|ms|master|location|colocation|order|fencing_topology|rsc_ticket|acl_target|acl_group|user|role|tag|xml)\\s+")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "group clone ms master location colocation order fencing_topology rsc_ticket acl_target acl_group user role tag xml" as Any])
            mode.starts = {
                let mode = Mode()
                mode.scope = .single("title")
                mode.end = .regex("[\\$\\w_][\\w_-]*")
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "property rsc_defaults op_defaults"
            mode.starts = {
                let mode = Mode()
                mode.scope = .single("title")
                mode.end = .regex("\\s*([\\w_-]+:)?")
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\\\[\\s\\S]")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("(ocf|systemd|service|lsb):[\\w_:-]+")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\b\\d+(\\.\\d+)?(ms|s|h|m)?")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("literal")
            mode.begin = .regex("[-]?(infinity|inf)")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("attr")
            mode.begin = .regex("([A-Za-z$_#][\\w_-]+)=")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("tag")
            mode.begin = .regex("</?")
            mode.end = .regex("/?>")
            mode.relevance = 0
            return mode
        }()),
    ]

    return lang
}

/// Register crmsh language
public extension HighlightJS {
    func registerCrmsh() {
        registerLanguage("crmsh", definition: crmshLanguage)
    }
}
