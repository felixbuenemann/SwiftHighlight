// Auto-generated from highlight.js
// Language: routeros

import Foundation

/// routeros language definition
public func routerosLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()

    lang.name = "MikroTik RouterOS script"
    lang.aliases = ["mikrotik"]
    lang.caseInsensitive = true
    lang.keywords = .grouped(["$pattern": ":?[\\w-]+" as Any, "literal": "true false yes no nothing nil null" as Any, "keyword": "foreach do while for if from to step else on-error and or not in :foreach :do :while :for :if :from :to :step :else :on-error :and :or :not :in :global :local :beep :delay :put :len :typeof :pick :log :time :set :find :environment :terminal :error :execute :parse :resolve :toarray :tobool :toid :toip :toip6 :tonum :tostr :totime" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("\\/\\*")
                    mode.end = .regex("\\*\\/")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\/\\/")
                    mode.end = .regex("$")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("<\\/")
                    mode.end = .regex(">")
                    return mode
                }(),
            ]
            mode.illegal = .regex(".")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("^#")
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
        .mode(mode4),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[\\w-]+=([^\\s{}\\[\\]()>]+)")
            mode.relevance = 0
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("attribute")
                    mode.begin = .regex("[^=]+")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("=")
                    mode.endsWithParent = true
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode4),
                        .mode(mode3),
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("literal")
                            mode.begin = .regex("\\b(true|false|yes|no|nothing|nil|null)\\b")
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("(\"[^\"]*\"|[^\\s{}\\[\\]]+)")
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("\\*[0-9a-fA-F]+")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\b(add|remove|enable|disable|set|get|print|export|edit|find|run|debug|error|info|warning)([\\s\\[(\\]|])")
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("built_in")
                    mode.begin = .regex("\\w+")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("built_in")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("(\\.\\./|/|\\s)((traffic-flow|traffic-generator|firewall|scheduler|aaa|accounting|address-list|address|align|area|bandwidth-server|bfd|bgp|bridge|client|clock|community|config|connection|console|customer|default|dhcp-client|dhcp-server|discovery|dns|e-mail|ethernet|filter|firmware|gps|graphing|group|hardware|health|hotspot|identity|igmp-proxy|incoming|instance|interface|ip|ipsec|ipv6|irq|l2tp-server|lcd|ldp|logging|mac-server|mac-winbox|mangle|manual|mirror|mme|mpls|nat|nd|neighbor|network|note|ntp|ospf|ospf-v3|ovpn-server|page|peer|pim|ping|policy|pool|port|ppp|pppoe-client|pptp-server|prefix|profile|proposal|proxy|queue|radius|resource|rip|ripng|route|routing|screen|script|security-profiles|server|service|service-port|settings|shares|smb|sms|sniffer|snmp|snooper|socks|sstp-server|system|tool|tracking|type|upgrade|upnp|user-manager|users|user|vlan|secret|vrrp|watchdog|web-access|wireless|pptp|pppoe|lan|wan|layer7-protocol|lease|simple|raw);?\\s)+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\.\\.")
                    mode.relevance = 0
                    return mode
                }(),
            ]
            return mode
        }()),
    ]

    mode1.scope = .single("string")
    mode1.begin = .regex("\"")
    mode1.end = .regex("\"")
    mode1.contains = [
        .mode(mode2),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.begin = .regex("\\$\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .mode(mode2),
            ]
            return mode
        }()),
    ]

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    mode3.scope = .single("variable")
    mode3.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$[\\w\\d#@][\\w\\d_]*")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\{(.*?)\\}")
            return mode
        }(),
    ]

    mode4.scope = .single("string")
    mode4.begin = .regex("'")
    mode4.end = .regex("'")

    return lang
}

/// Register routeros language
public extension HighlightJS {
    func registerRouteros() {
        registerLanguage("routeros", definition: routerosLanguage)
    }
}
