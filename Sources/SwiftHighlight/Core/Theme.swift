import Foundation

#if canImport(AppKit)
import AppKit
public typealias PlatformColor = NSColor
public typealias PlatformFont = NSFont
#elseif canImport(UIKit)
import UIKit
public typealias PlatformColor = UIColor
public typealias PlatformFont = UIFont
#endif

// MARK: - Theme Style

/// Style attributes for a syntax scope
public struct ThemeStyle {
    public var foregroundColor: PlatformColor?
    public var backgroundColor: PlatformColor?
    public var bold: Bool
    public var italic: Bool
    public var underline: Bool

    public init(
        foregroundColor: PlatformColor? = nil,
        backgroundColor: PlatformColor? = nil,
        bold: Bool = false,
        italic: Bool = false,
        underline: Bool = false
    ) {
        self.foregroundColor = foregroundColor
        self.backgroundColor = backgroundColor
        self.bold = bold
        self.italic = italic
        self.underline = underline
    }

    /// Create a style with just a foreground color
    public static func color(_ color: PlatformColor) -> ThemeStyle {
        ThemeStyle(foregroundColor: color)
    }

    /// Create a bold style with a foreground color
    public static func bold(_ color: PlatformColor) -> ThemeStyle {
        ThemeStyle(foregroundColor: color, bold: true)
    }

    /// Create an italic style with a foreground color
    public static func italic(_ color: PlatformColor) -> ThemeStyle {
        ThemeStyle(foregroundColor: color, italic: true)
    }
}

// MARK: - Theme

/// A syntax highlighting theme that maps scopes to styles
public struct Theme {
    /// Theme name
    public var name: String

    /// Default text style (for unhighlighted code)
    public var defaultStyle: ThemeStyle

    /// Background color for the code block
    public var backgroundColor: PlatformColor?

    /// Scope-to-style mapping
    public var styles: [String: ThemeStyle]

    public init(
        name: String = "custom",
        defaultStyle: ThemeStyle = ThemeStyle(),
        backgroundColor: PlatformColor? = nil,
        styles: [String: ThemeStyle] = [:]
    ) {
        self.name = name
        self.defaultStyle = defaultStyle
        self.backgroundColor = backgroundColor
        self.styles = styles
    }

    /// Get the style for a scope, falling back through the hierarchy
    /// e.g., "comment.line" falls back to "comment" if not found
    public func style(for scope: String) -> ThemeStyle {
        // Direct match
        if let style = styles[scope] {
            return style
        }

        // Try parent scopes (e.g., "string.special" → "string")
        var parts = scope.split(separator: ".")
        while parts.count > 1 {
            parts.removeLast()
            let parentScope = parts.joined(separator: ".")
            if let style = styles[parentScope] {
                return style
            }
        }

        // Handle space-separated compound scopes (e.g., "title function")
        if scope.contains(" ") {
            let subScopes = scope.split(separator: " ")
            // Try the last scope first (most specific)
            if let last = subScopes.last, let style = styles[String(last)] {
                return style
            }
            // Try the first scope
            if let first = subScopes.first, let style = styles[String(first)] {
                return style
            }
        }

        return defaultStyle
    }
}

// MARK: - Theme Pair (Light/Dark)

/// A pair of themes for light and dark mode
public struct ThemePair {
    public var light: Theme
    public var dark: Theme

    public init(light: Theme, dark: Theme) {
        self.light = light
        self.dark = dark
    }

    /// Get the appropriate theme for the current color scheme
    #if canImport(AppKit)
    public func theme(for appearance: NSAppearance? = nil) -> Theme {
        let app = appearance ?? NSApp?.effectiveAppearance
        if app?.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua {
            return dark
        }
        return light
    }
    #elseif canImport(UIKit)
    public func theme(for userInterfaceStyle: UIUserInterfaceStyle) -> Theme {
        switch userInterfaceStyle {
        case .dark:
            return dark
        default:
            return light
        }
    }
    #endif
}

// MARK: - Built-in Themes

public extension Theme {

    // MARK: GitHub

    /// GitHub light theme
    static var githubLight: Theme {
        Theme(
            name: "github-light",
            defaultStyle: ThemeStyle(foregroundColor: PlatformColor(r: 36, g: 41, b: 46)),
            backgroundColor: PlatformColor(r: 255, g: 255, b: 255),
            styles: [
                "doctag": .color(PlatformColor(r: 215, g: 58, b: 73)),
                "keyword": .color(PlatformColor(r: 215, g: 58, b: 73)),
                "template-tag": .color(PlatformColor(r: 215, g: 58, b: 73)),
                "template-variable": .color(PlatformColor(r: 215, g: 58, b: 73)),
                "type": .color(PlatformColor(r: 215, g: 58, b: 73)),
                "variable.language": .color(PlatformColor(r: 215, g: 58, b: 73)),
                "title": .color(PlatformColor(r: 111, g: 66, b: 193)),
                "title.class": .color(PlatformColor(r: 111, g: 66, b: 193)),
                "title.class.inherited": .color(PlatformColor(r: 111, g: 66, b: 193)),
                "title.function": .color(PlatformColor(r: 111, g: 66, b: 193)),
                "attr": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "attribute": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "literal": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "meta": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "number": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "operator": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "variable": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "selector-attr": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "selector-class": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "selector-id": .color(PlatformColor(r: 0, g: 92, b: 197)),
                "regexp": .color(PlatformColor(r: 3, g: 47, b: 98)),
                "string": .color(PlatformColor(r: 3, g: 47, b: 98)),
                "built_in": .color(PlatformColor(r: 227, g: 98, b: 9)),
                "symbol": .color(PlatformColor(r: 227, g: 98, b: 9)),
                "comment": .color(PlatformColor(r: 106, g: 115, b: 125)),
                "code": .color(PlatformColor(r: 106, g: 115, b: 125)),
                "formula": .color(PlatformColor(r: 106, g: 115, b: 125)),
                "name": .color(PlatformColor(r: 34, g: 134, b: 58)),
                "quote": .color(PlatformColor(r: 34, g: 134, b: 58)),
                "selector-tag": .color(PlatformColor(r: 34, g: 134, b: 58)),
                "selector-pseudo": .color(PlatformColor(r: 34, g: 134, b: 58)),
                "subst": .color(PlatformColor(r: 36, g: 41, b: 46)),
                "section": .bold(PlatformColor(r: 0, g: 92, b: 197)),
                "bullet": .color(PlatformColor(r: 115, g: 92, b: 15)),
                "emphasis": ThemeStyle(italic: true),
                "strong": ThemeStyle(bold: true),
                "addition": ThemeStyle(
                    foregroundColor: PlatformColor(r: 34, g: 134, b: 58),
                    backgroundColor: PlatformColor(r: 240, g: 255, b: 244)
                ),
                "deletion": ThemeStyle(
                    foregroundColor: PlatformColor(r: 179, g: 29, b: 40),
                    backgroundColor: PlatformColor(r: 255, g: 238, b: 240)
                ),
            ]
        )
    }

    /// GitHub dark theme
    static var githubDark: Theme {
        Theme(
            name: "github-dark",
            defaultStyle: ThemeStyle(foregroundColor: PlatformColor(r: 201, g: 209, b: 217)),
            backgroundColor: PlatformColor(r: 13, g: 17, b: 23),
            styles: [
                "doctag": .color(PlatformColor(r: 255, g: 123, b: 114)),
                "keyword": .color(PlatformColor(r: 255, g: 123, b: 114)),
                "template-tag": .color(PlatformColor(r: 255, g: 123, b: 114)),
                "template-variable": .color(PlatformColor(r: 255, g: 123, b: 114)),
                "type": .color(PlatformColor(r: 255, g: 123, b: 114)),
                "variable.language": .color(PlatformColor(r: 255, g: 123, b: 114)),
                "title": .color(PlatformColor(r: 210, g: 168, b: 255)),
                "title.class": .color(PlatformColor(r: 210, g: 168, b: 255)),
                "title.class.inherited": .color(PlatformColor(r: 210, g: 168, b: 255)),
                "title.function": .color(PlatformColor(r: 210, g: 168, b: 255)),
                "attr": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "attribute": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "literal": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "meta": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "number": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "operator": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "variable": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "selector-attr": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "selector-class": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "selector-id": .color(PlatformColor(r: 121, g: 192, b: 255)),
                "regexp": .color(PlatformColor(r: 165, g: 214, b: 255)),
                "string": .color(PlatformColor(r: 165, g: 214, b: 255)),
                "built_in": .color(PlatformColor(r: 255, g: 166, b: 87)),
                "symbol": .color(PlatformColor(r: 255, g: 166, b: 87)),
                "comment": .color(PlatformColor(r: 139, g: 148, b: 158)),
                "code": .color(PlatformColor(r: 139, g: 148, b: 158)),
                "formula": .color(PlatformColor(r: 139, g: 148, b: 158)),
                "name": .color(PlatformColor(r: 126, g: 231, b: 135)),
                "quote": .color(PlatformColor(r: 126, g: 231, b: 135)),
                "selector-tag": .color(PlatformColor(r: 126, g: 231, b: 135)),
                "selector-pseudo": .color(PlatformColor(r: 126, g: 231, b: 135)),
                "subst": .color(PlatformColor(r: 201, g: 209, b: 217)),
                "section": .bold(PlatformColor(r: 31, g: 111, b: 235)),
                "bullet": .color(PlatformColor(r: 242, g: 204, b: 96)),
                "emphasis": ThemeStyle(italic: true),
                "strong": ThemeStyle(bold: true),
                "addition": ThemeStyle(
                    foregroundColor: PlatformColor(r: 175, g: 245, b: 180),
                    backgroundColor: PlatformColor(r: 3, g: 58, b: 22)
                ),
                "deletion": ThemeStyle(
                    foregroundColor: PlatformColor(r: 255, g: 220, b: 215),
                    backgroundColor: PlatformColor(r: 103, g: 6, b: 12)
                ),
            ]
        )
    }

    // MARK: Xcode

    /// Xcode light theme
    static var xcodeLight: Theme {
        Theme(
            name: "xcode-light",
            defaultStyle: ThemeStyle(foregroundColor: PlatformColor(r: 0, g: 0, b: 0)),
            backgroundColor: PlatformColor(r: 255, g: 255, b: 255),
            styles: [
                "comment": .color(PlatformColor(r: 0, g: 116, b: 0)),
                "quote": .color(PlatformColor(r: 0, g: 116, b: 0)),
                "tag": .color(PlatformColor(r: 170, g: 13, b: 145)),
                "attribute": .color(PlatformColor(r: 170, g: 13, b: 145)),
                "keyword": .color(PlatformColor(r: 170, g: 13, b: 145)),
                "selector-tag": .color(PlatformColor(r: 170, g: 13, b: 145)),
                "literal": .color(PlatformColor(r: 170, g: 13, b: 145)),
                "name": .color(PlatformColor(r: 170, g: 13, b: 145)),
                "variable": .color(PlatformColor(r: 63, g: 110, b: 116)),
                "template-variable": .color(PlatformColor(r: 63, g: 110, b: 116)),
                "code": .color(PlatformColor(r: 196, g: 26, b: 22)),
                "string": .color(PlatformColor(r: 196, g: 26, b: 22)),
                "regexp": .color(PlatformColor(r: 14, g: 14, b: 255)),
                "link": .color(PlatformColor(r: 14, g: 14, b: 255)),
                "title": .color(PlatformColor(r: 28, g: 0, b: 207)),
                "symbol": .color(PlatformColor(r: 28, g: 0, b: 207)),
                "bullet": .color(PlatformColor(r: 28, g: 0, b: 207)),
                "number": .color(PlatformColor(r: 28, g: 0, b: 207)),
                "section": .color(PlatformColor(r: 100, g: 56, b: 32)),
                "meta": .color(PlatformColor(r: 100, g: 56, b: 32)),
                "title.class": .color(PlatformColor(r: 92, g: 38, b: 153)),
                "type": .color(PlatformColor(r: 92, g: 38, b: 153)),
                "built_in": .color(PlatformColor(r: 92, g: 38, b: 153)),
                "params": .color(PlatformColor(r: 92, g: 38, b: 153)),
                "attr": .color(PlatformColor(r: 131, g: 108, b: 40)),
                "subst": .color(PlatformColor(r: 0, g: 0, b: 0)),
                "formula": ThemeStyle(
                    backgroundColor: PlatformColor(r: 238, g: 238, b: 238),
                    italic: true
                ),
                "addition": ThemeStyle(backgroundColor: PlatformColor(r: 186, g: 238, b: 186)),
                "deletion": ThemeStyle(backgroundColor: PlatformColor(r: 255, g: 200, b: 189)),
                "selector-id": .color(PlatformColor(r: 155, g: 112, b: 63)),
                "selector-class": .color(PlatformColor(r: 155, g: 112, b: 63)),
                "doctag": ThemeStyle(bold: true),
                "emphasis": ThemeStyle(italic: true),
                "strong": ThemeStyle(bold: true),
            ]
        )
    }

    /// Xcode dark theme
    static var xcodeDark: Theme {
        Theme(
            name: "xcode-dark",
            defaultStyle: ThemeStyle(foregroundColor: PlatformColor(r: 147, g: 149, b: 153)),
            backgroundColor: PlatformColor(r: 40, g: 43, b: 53),
            styles: [
                "comment": .color(PlatformColor(r: 104, g: 106, b: 113)),
                "tag": .color(PlatformColor(r: 126, g: 128, b: 134)),
                "subst": .color(PlatformColor(r: 147, g: 149, b: 153)),
                "punctuation": .color(PlatformColor(r: 147, g: 149, b: 153)),
                "operator": .color(PlatformColor(r: 147, g: 149, b: 153)),
                "bullet": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "variable": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "template-variable": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "selector-tag": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "name": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "deletion": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "symbol": .color(PlatformColor(r: 120, g: 109, b: 197)),
                "number": .color(PlatformColor(r: 120, g: 109, b: 197)),
                "link": .color(PlatformColor(r: 120, g: 109, b: 197)),
                "attr": .color(PlatformColor(r: 120, g: 109, b: 197)),
                "variable.constant": .color(PlatformColor(r: 120, g: 109, b: 197)),
                "literal": .color(PlatformColor(r: 120, g: 109, b: 197)),
                "title": .color(PlatformColor(r: 67, g: 130, b: 136)),
                "title.class": .color(PlatformColor(r: 67, g: 130, b: 136)),
                "code": .color(PlatformColor(r: 223, g: 0, b: 2)),
                "addition": .color(PlatformColor(r: 223, g: 0, b: 2)),
                "title.class.inherited": .color(PlatformColor(r: 223, g: 0, b: 2)),
                "string": .color(PlatformColor(r: 223, g: 0, b: 2)),
                "built_in": .color(PlatformColor(r: 0, g: 160, b: 190)),
                "doctag": .color(PlatformColor(r: 0, g: 160, b: 190)),
                "quote": .color(PlatformColor(r: 0, g: 160, b: 190)),
                "regexp": .color(PlatformColor(r: 0, g: 160, b: 190)),
                "attribute": .color(PlatformColor(r: 121, g: 14, b: 173)),
                "title.function": .color(PlatformColor(r: 121, g: 14, b: 173)),
                "section": .color(PlatformColor(r: 121, g: 14, b: 173)),
                "type": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "template-tag": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "keyword": .color(PlatformColor(r: 178, g: 24, b: 137)),
                "meta": .color(PlatformColor(r: 199, g: 124, b: 72)),
                "emphasis": ThemeStyle(
                    foregroundColor: PlatformColor(r: 178, g: 24, b: 137),
                    italic: true
                ),
                "strong": ThemeStyle(
                    foregroundColor: PlatformColor(r: 67, g: 130, b: 136),
                    bold: true
                ),
            ]
        )
    }

    // MARK: VS Code

    /// VS Code light theme
    static var vsLight: Theme {
        Theme(
            name: "vs-light",
            defaultStyle: ThemeStyle(foregroundColor: PlatformColor(r: 0, g: 0, b: 0)),
            backgroundColor: PlatformColor(r: 255, g: 255, b: 255),
            styles: [
                "comment": .color(PlatformColor(r: 0, g: 128, b: 0)),
                "quote": .color(PlatformColor(r: 0, g: 128, b: 0)),
                "variable": .color(PlatformColor(r: 0, g: 128, b: 0)),
                "keyword": .color(PlatformColor(r: 0, g: 0, b: 255)),
                "selector-tag": .color(PlatformColor(r: 0, g: 0, b: 255)),
                "built_in": .color(PlatformColor(r: 0, g: 0, b: 255)),
                "name": .color(PlatformColor(r: 0, g: 0, b: 255)),
                "tag": .color(PlatformColor(r: 0, g: 0, b: 255)),
                "string": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "title": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "section": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "attribute": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "literal": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "template-tag": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "template-variable": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "type": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "addition": .color(PlatformColor(r: 163, g: 21, b: 21)),
                "deletion": .color(PlatformColor(r: 43, g: 145, b: 175)),
                "selector-attr": .color(PlatformColor(r: 43, g: 145, b: 175)),
                "selector-pseudo": .color(PlatformColor(r: 43, g: 145, b: 175)),
                "meta": .color(PlatformColor(r: 43, g: 145, b: 175)),
                "doctag": .color(PlatformColor(r: 128, g: 128, b: 128)),
                "attr": .color(PlatformColor(r: 255, g: 0, b: 0)),
                "symbol": .color(PlatformColor(r: 0, g: 176, b: 232)),
                "bullet": .color(PlatformColor(r: 0, g: 176, b: 232)),
                "link": .color(PlatformColor(r: 0, g: 176, b: 232)),
                "emphasis": ThemeStyle(italic: true),
                "strong": ThemeStyle(bold: true),
            ]
        )
    }

    /// VS Code dark theme
    static var vsDark: Theme {
        Theme(
            name: "vs-dark",
            defaultStyle: ThemeStyle(foregroundColor: PlatformColor(r: 204, g: 204, b: 204)),
            backgroundColor: PlatformColor(r: 32, g: 32, b: 32),
            styles: [
                "comment": .color(PlatformColor(r: 106, g: 153, b: 84)),
                "doctag": .color(PlatformColor(r: 106, g: 153, b: 84)),
                "quote": .color(PlatformColor(r: 106, g: 153, b: 84)),
                "variable": .color(PlatformColor(r: 106, g: 153, b: 84)),
                "keyword": .color(PlatformColor(r: 87, g: 156, b: 214)),
                "selector-tag": .color(PlatformColor(r: 87, g: 156, b: 214)),
                "built_in": .color(PlatformColor(r: 87, g: 156, b: 214)),
                "name": .color(PlatformColor(r: 87, g: 156, b: 214)),
                "tag": .color(PlatformColor(r: 87, g: 156, b: 214)),
                "string": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "title": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "section": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "attribute": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "literal": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "template-tag": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "template-variable": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "type": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "addition": .color(PlatformColor(r: 206, g: 145, b: 120)),
                "deletion": .color(PlatformColor(r: 212, g: 212, b: 212)),
                "selector-attr": .color(PlatformColor(r: 212, g: 212, b: 212)),
                "selector-pseudo": .color(PlatformColor(r: 212, g: 212, b: 212)),
                "meta": .color(PlatformColor(r: 212, g: 212, b: 212)),
                "attr": .color(PlatformColor(r: 157, g: 220, b: 254)),
                "symbol": .color(PlatformColor(r: 0, g: 176, b: 232)),
                "bullet": .color(PlatformColor(r: 0, g: 176, b: 232)),
                "link": .color(PlatformColor(r: 0, g: 176, b: 232)),
                "emphasis": ThemeStyle(italic: true),
                "strong": ThemeStyle(bold: true),
            ]
        )
    }
}

// MARK: - Theme Pairs

public extension ThemePair {
    /// GitHub theme pair (light/dark)
    static var github: ThemePair {
        ThemePair(light: .githubLight, dark: .githubDark)
    }

    /// Xcode theme pair (light/dark)
    static var xcode: ThemePair {
        ThemePair(light: .xcodeLight, dark: .xcodeDark)
    }

    /// VS Code theme pair (light/dark)
    static var vs: ThemePair {
        ThemePair(light: .vsLight, dark: .vsDark)
    }
}

// MARK: - Color Helpers

extension PlatformColor {
    /// Create a color from RGB values (0-255)
    convenience init(r: Int, g: Int, b: Int, a: CGFloat = 1.0) {
        self.init(
            red: CGFloat(r) / 255.0,
            green: CGFloat(g) / 255.0,
            blue: CGFloat(b) / 255.0,
            alpha: a
        )
    }

    /// Convert to hex string for CSS
    var hexString: String {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        #if canImport(AppKit)
        if let rgbColor = usingColorSpace(.sRGB) {
            r = rgbColor.redComponent
            g = rgbColor.greenComponent
            b = rgbColor.blueComponent
        }
        #else
        getRed(&r, green: &g, blue: &b, alpha: &a)
        #endif
        return String(format: "#%02X%02X%02X", Int(r * 255), Int(g * 255), Int(b * 255))
    }
}
