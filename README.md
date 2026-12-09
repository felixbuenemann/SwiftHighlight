# SwiftHighlight

A Swift port of [highlight.js](https://highlightjs.org/) for syntax highlighting in Swift applications.

## Features

- **194 languages** supported out of the box
- Pure Swift implementation with no dependencies
- Cross-platform: macOS, iOS, tvOS, watchOS
- Auto-detection of language
- HTML and NSAttributedString output
- Built-in themes with light/dark mode support
- Compatible with highlight.js CSS themes

## Installation

### Swift Package Manager

Add SwiftHighlight to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/user/SwiftHighlight.git", from: "1.0.0")
]
```

Or add it in Xcode via File → Add Package Dependencies.

## Usage

### Basic Highlighting

```swift
import SwiftHighlight

let hljs = HighlightJS()
Languages.registerAll(hljs)

// Highlight with explicit language
let result = try hljs.highlight("let x = 42", language: "swift")
print(result.value)
// <span class="hljs-keyword">let</span> x = <span class="hljs-number">42</span>

// Auto-detect language
let auto = hljs.highlightAuto("function hello() { return 'world'; }")
print(auto.language) // "javascript"
print(auto.value)
```

### Register Specific Languages

For smaller bundle size, register only the languages you need:

```swift
let hljs = HighlightJS()
hljs.registerLanguage("swift", definition: swiftLanguage)
hljs.registerLanguage("python", definition: pythonLanguage)
hljs.registerLanguage("javascript", definition: javascriptLanguage)
```

### Custom Class Prefix

```swift
let hljs = HighlightJS()
hljs.configure(options: HighlightOptions(classPrefix: "code-"))
```

### HTML Output

```swift
let hljs = HighlightJS()
Languages.registerAll(hljs)

let result = hljs.highlight("let x = 42", language: "swift", ignoreIllegals: true)
print(result.value)
// <span class="hljs-keyword">let</span> x = <span class="hljs-number">42</span>
```

### AttributedString Output

```swift
let hljs = HighlightJS()
Languages.registerAll(hljs)

// Use a built-in theme (supports light/dark mode)
let theme = ThemePair.github.theme(for: appearance)

let attributed = hljs.highlightAttributed(
    "let x = 42",
    language: "swift",
    theme: theme
)
// Returns NSAttributedString ready for display
```

### SwiftUI Integration

```swift
import SwiftUI
import SwiftHighlight

struct CodeView: View {
    let code: String
    let language: String
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        let hljs = HighlightJS()
        Languages.registerAll(hljs)

        let theme = colorScheme == .dark ? Theme.githubDark : Theme.githubLight
        let attributed = hljs.highlightAttributed(code, language: language, theme: theme)

        Text(AttributedString(attributed))
            .textSelection(.enabled)
    }
}
```

## Supported Languages

SwiftHighlight supports 194 languages including:

- **Popular**: JavaScript, TypeScript, Python, Ruby, Java, C, C++, C#, Go, Rust, Swift, Kotlin, PHP
- **Web**: HTML, CSS, SCSS, Less, JSON, XML, Markdown
- **Shell**: Bash, PowerShell, Shell
- **Data**: SQL, YAML, TOML/INI
- **And many more**: See `Languages.all` for the complete list

## Themes

### Built-in Themes

SwiftHighlight includes themes with light/dark mode support:

- `ThemePair.github` - GitHub style
- `ThemePair.xcode` - Xcode style
- `ThemePair.vs` - Visual Studio style

### CSS Themes (HTML output)

HTML output uses CSS classes compatible with highlight.js themes. You can use any [highlight.js theme](https://highlightjs.org/demo) by including the CSS.

Example classes:
- `.hljs-keyword` - language keywords
- `.hljs-string` - string literals
- `.hljs-number` - numeric literals
- `.hljs-comment` - comments
- `.hljs-function` - function names

## Credits

This is a Swift port of [highlight.js](https://github.com/highlightjs/highlight.js) by Ivan Sagalaev and contributors. The built-in grammar updates are synced through highlight.js commit [`d483940c`](https://github.com/highlightjs/highlight.js/commit/d483940ce587d1074b055024c30b7fa0ffff9b48), which reports version 11.12.0.

Regenerate a grammar from the sibling highlight.js checkout with Node.js 22.15 or newer.

```sh
node tools/convert-languages.js swift
```

Pass `--source /path/to/highlight.js/src` to use a different checkout. Use `--all` to regenerate every built-in grammar.

Run the upstream markup fixtures against the Swift port using the same checkout.

```sh
HIGHLIGHT_JS_CHECKOUT=../highlight.js swift test --filter UpstreamMarkupTests
```

## License

SwiftHighlight is distributed under the [MIT License](LICENSE). The port includes code derived from highlight.js under its [BSD 3-Clause License](LICENSE.highlight.js) and accompanying [notice](NOTICE.txt).
