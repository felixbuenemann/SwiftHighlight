// Auto-generated from highlight.js
// Language: freedesktop

import Foundation

/// freedesktop language definition
public func freedesktopLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "FreeDesktop config"
    lang.aliases = ["desktop", "systemd"]
    lang.caseInsensitive = false
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("#")
            mode.end = .regex("$")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("section")
            mode.begin = .regex("^\\[(wifi-security|wifi|vpn|ipv6|ipv4|connection|Unit|Timer|Swap|Socket|Slice|Service|Scope|Path|Mount|Manager|Journal|Install|Desktop Entry|Desktop Action\\s+[A-Za-z0-9_-]+|Bridge|Automount|802-3-ethernet|802-11-wireless-security|802-11-wireless)\\]$")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("^[A-Za-z0-9_-]+(\\[[A-Za-z0-9_@.]+\\])?(?=\\s*=)")
            mode.beginScope = .single("attr")
            mode.end = .regex("$")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("operator")
                    mode.match = .regex("=")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.begin = .regex("\"")
                    mode.end = .regex("\"")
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
                    mode.scope = .single("literal")
                    mode.match = .regex("\\b(Application|Link|Directory|forking|oneshot|OneShot|true|false|True|False)\\b")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("variable")
                    mode.match = .regex("%[a-zA-Z]")
                    return mode
                }()),
            ]
            return mode
        }()),
    ]

    return lang
}

/// Register freedesktop language
public extension HighlightJS {
    func registerFreedesktop() {
        registerLanguage("freedesktop", definition: freedesktopLanguage)
    }
}
