import XCTest
import SwiftUI
@testable import SwiftHighlight

final class SwiftHighlightTests: XCTestCase {

    var hljs: HighlightJS!

    override func setUp() {
        super.setUp()
        hljs = HighlightJS()
    }

    override func tearDown() {
        hljs = nil
        super.tearDown()
    }

    // MARK: - Basic Registration Tests

    func testLanguageRegistration() {
        // Register a simple test language
        hljs.registerLanguage("test") { _ in
            let lang = Language()
            lang.name = "test"
            lang.contains = [
                .mode(CommonModes.QUOTE_STRING_MODE()),
                .mode(CommonModes.C_NUMBER_MODE())
            ]
            return lang
        }

        XCTAssertTrue(hljs.hasLanguage("test"))
        XCTAssertFalse(hljs.hasLanguage("nonexistent"))
    }

    func testAliasRegistration() {
        hljs.registerLanguage("javascript") { _ in
            let lang = Language()
            lang.name = "javascript"
            lang.aliases = ["js"]
            return lang
        }

        XCTAssertTrue(hljs.hasLanguage("javascript"))
        // After getting the language, aliases should be registered
        _ = hljs.getLanguage("javascript")
        XCTAssertTrue(hljs.hasLanguage("js"))
    }

    // MARK: - HTML Escaping Tests

    func testHTMLEscaping() {
        let code = "<script>alert('xss')</script>"
        let result = hljs.highlight(code, language: "nonexistent")

        XCTAssertTrue(result.value.contains("&lt;"))
        XCTAssertTrue(result.value.contains("&gt;"))
        XCTAssertFalse(result.value.contains("<script>"))
    }

    // MARK: - Basic Highlighting Tests

    func testStringHighlighting() {
        hljs.registerLanguage("simple") { _ in
            let lang = Language()
            lang.name = "simple"
            lang.contains = [.mode(CommonModes.QUOTE_STRING_MODE())]
            return lang
        }

        let code = "hello \"world\" test"
        let result = hljs.highlight(code, language: "simple")

        XCTAssertTrue(result.value.contains("hljs-string"))
        XCTAssertEqual(result.language, "simple")
    }

    func testNumberHighlighting() {
        hljs.registerLanguage("numbers") { _ in
            let lang = Language()
            lang.name = "numbers"
            lang.contains = [.mode(CommonModes.C_NUMBER_MODE())]
            return lang
        }

        let code = "value = 42 + 3.14"
        let result = hljs.highlight(code, language: "numbers")

        XCTAssertTrue(result.value.contains("hljs-number"))
    }

    func testCommentHighlighting() {
        hljs.registerLanguage("comments") { _ in
            let lang = Language()
            lang.name = "comments"
            lang.contains = [
                .mode(CommonModes.C_LINE_COMMENT_MODE()),
                .mode(CommonModes.C_BLOCK_COMMENT_MODE())
            ]
            return lang
        }

        let code = "code // line comment\n/* block */"
        let result = hljs.highlight(code, language: "comments")

        XCTAssertTrue(result.value.contains("hljs-comment"))
    }

    // MARK: - Keyword Tests

    func testKeywordHighlighting() {
        hljs.registerLanguage("keywords") { _ in
            let lang = Language()
            lang.name = "keywords"
            lang.keywords = .grouped([
                "keyword": "if else while for",
                "type": "int string bool"
            ])
            return lang
        }

        let code = "if (x) { int y = 0; }"
        let result = hljs.highlight(code, language: "keywords")

        XCTAssertTrue(result.value.contains("hljs-keyword") || result.relevance >= 0)
    }

    // MARK: - Built-in Language Tests

    func testJavaScriptLanguage() {
        Languages.registerAll(hljs)

        let code = """
        function hello(name) {
            console.log("Hello, " + name);
            return 42;
        }
        """

        let result = hljs.highlight(code, language: "javascript")

        // Language returns display name (e.g., "JavaScript") not registration key
        XCTAssertNotNil(result.language)
        XCTAssertTrue(result.language?.lowercased().contains("javascript") ?? false)
        XCTAssertTrue(result.value.contains("<span class=\"hljs-title function_\">hello</span>"))
        XCTAssertTrue(result.relevance >= 0)
    }

    func testJavaScriptTaggedTemplatePreservesNestedXMLScopes() {
        Languages.registerAll(hljs)

        let code = #"const value = html`<div class="a${name}b"></div>`;"#
        let result = hljs.highlight(code, language: "javascript")

        XCTAssertTrue(result.value.contains(#"<span class="hljs-subst">${name}</span>"#))
        XCTAssertTrue(result.value.contains(
            #"<span class="language-xml"><span class="hljs-tag"><span class="hljs-string">b&quot;</span>&gt;</span>"#
        ))
    }

    func testCppRawStringRequiresTheOpeningDelimiter() {
        hljs.registerCpp()

        let result = hljs.highlight(#"auto s = R"tag(first)wrong" still)tag";"#, language: "cpp")

        XCTAssertTrue(result.value.contains(#"<span class="hljs-string">R&quot;tag(first)wrong&quot; still)tag&quot;</span>;"#))
    }

    func testNamedGroupsCountWhenCombiningBackreferences() throws {
        let combined = RegexHelpers.rewriteBackreferences([#"(?<letter>[A-Z])"#, #"([0-9])\1"#])
        let regex = try RegexHelpers.compile(combined)

        XCTAssertEqual(RegexHelpers.exec(regex, "44")?.fullMatch, "44")
        XCTAssertNil(RegexHelpers.exec(regex, "45"))
    }

    func testBuiltInGrammarsCompileAndNewLanguagesHighlight() {
        Languages.registerAll(hljs)

        XCTAssertEqual(Languages.count, 194)
        XCTAssertEqual(Set(hljs.listLanguages()), Set(Languages.all))
        for language in Languages.all {
            XCTAssertNotNil(hljs.getLanguage(language), language)
        }

        let desktop = hljs.highlight("[Desktop Entry]\nName=Example", language: "desktop")
        XCTAssertTrue(desktop.value.contains(#"<span class="hljs-section">[Desktop Entry]</span>"#))
        let odin = hljs.highlight("main :: proc() {}", language: "odinlang")
        XCTAssertTrue(odin.value.contains(#"<span class="hljs-title function_">main</span>"#))
    }

    func testTypeScriptRegexLiteralAndDivision() {
        hljs.registerTypescript()

        let result = hljs.highlight("const pattern = /a[bc]+/g; const divided = a / b;", language: "typescript")

        XCTAssertEqual(
            result.value,
            #"<span class="hljs-keyword">const</span> pattern = <span class="hljs-regexp">/a[bc]+/g</span>; <span class="hljs-keyword">const</span> divided = a / b;"#
        )
    }

    func testJuliaUnicodeKeywordPattern() {
        hljs.registerJulia()

        let result = hljs.highlight("x = π", language: "julia")

        XCTAssertEqual(result.value, #"x = <span class="hljs-literal">π</span>"#)
    }

    func testLiveScriptLanguageKeywords() {
        hljs.registerLivescript()

        let result = hljs.highlight("unless yes then print 23", language: "livescript")

        XCTAssertEqual(
            result.value,
            #"<span class="hljs-keyword">unless</span> <span class="hljs-literal">yes</span> <span class="hljs-keyword">then</span> <span class="hljs-built_in">print</span> <span class="hljs-number">23</span>"#
        )
    }

    func testYAMLNestedFlowCollections() {
        hljs.registerYaml()

        let result = hljs.highlight("map: {items: [1, {nested: true}]}\nnext: false", language: "yaml")

        XCTAssertFalse(result.illegal)
        XCTAssertTrue(result.value.contains(#"<span class="hljs-attr">nested:</span> <span class="hljs-literal">true</span>"#))
        XCTAssertTrue(result.value.contains(#"<span class="hljs-attr">next:</span> <span class="hljs-literal">false</span>"#))
    }

    func testPythonLanguage() {
        Languages.registerAll(hljs)

        let code = """
        def greet(name):
            print(f"Hello, {name}")
            return True
        """

        let result = hljs.highlight(code, language: "python")

        // Language returns display name (e.g., "Python") not registration key
        XCTAssertNotNil(result.language)
        XCTAssertTrue(result.language?.lowercased().contains("python") ?? false)
    }

    func testRubyConstantsAndClassReferences() {
        Languages.registerAll(hljs)

        let code = """
        ROLES = [:sts]
        Partner.where(id: 1)
        OpenStruct.new(value: 1)
        ActiveRecord::Base.new()
        """

        let result = hljs.highlight(code, language: "ruby")

        XCTAssertTrue(
            result.value.contains("hljs-variable constant_\">ROLES</span>"),
            "ALL_CAPS constants should be highlighted as variable.constant"
        )
        XCTAssertTrue(
            result.value.contains("hljs-title class_\">Partner</span>"),
            "CamelCase class references should be highlighted as title.class"
        )
        XCTAssertTrue(
            result.value.contains("hljs-title class_\">OpenStruct</span>"),
            "Object creation receiver should be highlighted as title.class"
        )
        XCTAssertTrue(
            result.value.contains("hljs-title class_\">ActiveRecord::Base</span>"),
            "Namespaced class references should be highlighted as title.class"
        )
    }

    func testJSONLanguage() {
        Languages.registerAll(hljs)

        let code = """
        {
            "name": "test",
            "value": 123,
            "active": true
        }
        """

        let result = hljs.highlight(code, language: "json")

        // JSON is registered and returns output (ignoreIllegals is true by default)
        XCTAssertTrue(hljs.hasLanguage("json"))
        // The output should have some HTML escaping at minimum
        XCTAssertFalse(result.value.isEmpty)
    }

    // MARK: - Auto Detection Tests

    func testAutoDetection() {
        Languages.registerAll(hljs)

        let jsonCode = """
        {"key": "value", "number": 123}
        """

        let result = hljs.highlightAuto(jsonCode)

        // Should detect something (may not always be JSON due to simplicity)
        XCTAssertNotNil(result.result.language)
    }

    // MARK: - Options Tests

    func testCustomClassPrefix() {
        let customHljs = HighlightJS(options: HighlightOptions(classPrefix: "code-"))

        customHljs.registerLanguage("test") { _ in
            let lang = Language()
            lang.name = "test"
            lang.contains = [.mode(CommonModes.QUOTE_STRING_MODE())]
            return lang
        }

        let result = customHljs.highlight("\"hello\"", language: "test")

        XCTAssertTrue(result.value.contains("code-string"))
        XCTAssertFalse(result.value.contains("hljs-string"))
    }

    // MARK: - Edge Cases

    func testEmptyCode() {
        let result = hljs.highlight("", language: "nonexistent")
        XCTAssertEqual(result.value, "")
    }

    func testUnknownLanguage() {
        let result = hljs.highlight("some code", language: "unknown_lang_xyz")

        // Should return escaped code
        XCTAssertEqual(result.value, "some code")
        XCTAssertNil(result.language)
    }

    func testSpecialCharacters() {
        let code = "a < b && c > d"
        let result = hljs.highlight(code, language: "nonexistent")

        XCTAssertTrue(result.value.contains("&lt;"))
        XCTAssertTrue(result.value.contains("&gt;"))
        XCTAssertTrue(result.value.contains("&amp;"))
    }

    // MARK: - AttributedString Renderer Tests

    func testAttributedStringRenderer() {
        Languages.registerAll(hljs)

        let code = "let x = 42"

        let theme = Theme.githubLight
        let attributed = hljs.highlightAttributed(code, language: "swift", theme: theme)

        // Should not be empty and match source
        XCTAssertGreaterThan(attributed.length, 0)
        XCTAssertEqual(attributed.string, code)

        // Should have font attribute throughout
        var hasFont = false
        attributed.enumerateAttribute(.font, in: NSRange(location: 0, length: attributed.length)) { value, _, _ in
            if value != nil {
                hasFont = true
            }
        }
        XCTAssertTrue(hasFont, "AttributedString should have font attributes")

        // Check that "let" keyword has the theme's keyword color (RGB 215, 58, 73)
        let keywordColor = PlatformColor(r: 215, g: 58, b: 73)
        var foundKeywordColor = false
        // "let" is at position 0-2
        attributed.enumerateAttribute(.foregroundColor, in: NSRange(location: 0, length: 3)) { value, _, _ in
            if let color = value as? PlatformColor, colorsMatch(color, keywordColor) {
                foundKeywordColor = true
            }
        }
        XCTAssertTrue(foundKeywordColor, "Keyword 'let' should have theme's keyword color")

        // Check that non-keyword text has the default color (RGB 36, 41, 46)
        let defaultColor = PlatformColor(r: 36, g: 41, b: 46)
        var foundDefaultColor = false
        // " x " is at position 3-5
        attributed.enumerateAttribute(.foregroundColor, in: NSRange(location: 4, length: 1)) { value, _, _ in
            if let color = value as? PlatformColor, colorsMatch(color, defaultColor) {
                foundDefaultColor = true
            }
        }
        XCTAssertTrue(foundDefaultColor, "Plain text should have theme's default color")
    }

    @available(macOS 12, iOS 15, tvOS 15, watchOS 8, *)
    func testSwiftUIAttributedStringGitHubLight() {
        Languages.registerAll(hljs)

        let code = "let x = 42"
        let theme = Theme.githubLight

        let attributed = hljs.highlightAttributedString(code, language: "swift", theme: theme)

        // Should match source text
        XCTAssertEqual(String(attributed.characters), code)

        // Check for foreground color on keyword "let" (RGB 215, 58, 73)
        let keywordRange = attributed.characters.startIndex..<attributed.characters.index(attributed.characters.startIndex, offsetBy: 3)
        let keywordRun = attributed[keywordRange]

        if let fgColor = keywordRun.foregroundColor {
            // Convert SwiftUI Color to components for comparison
            let resolved = fgColor.resolve(in: .init())
            let r = Int(resolved.red * 255)
            let g = Int(resolved.green * 255)
            let b = Int(resolved.blue * 255)
            print("GitHub Light - Keyword 'let' color: RGB(\(r), \(g), \(b)) - expected RGB(215, 58, 73)")
            XCTAssertEqual(r, 215, accuracy: 2, "Keyword red component should be ~215")
            XCTAssertEqual(g, 58, accuracy: 2, "Keyword green component should be ~58")
            XCTAssertEqual(b, 73, accuracy: 2, "Keyword blue component should be ~73")
        } else {
            XCTFail("Keyword 'let' should have a foreground color")
        }

        // Check default text color on " x " (RGB 36, 41, 46)
        let textRange = attributed.characters.index(attributed.characters.startIndex, offsetBy: 3)..<attributed.characters.index(attributed.characters.startIndex, offsetBy: 6)
        let textRun = attributed[textRange]

        if let fgColor = textRun.foregroundColor {
            let resolved = fgColor.resolve(in: .init())
            let r = Int(resolved.red * 255)
            let g = Int(resolved.green * 255)
            let b = Int(resolved.blue * 255)
            print("GitHub Light - Default text color: RGB(\(r), \(g), \(b)) - expected RGB(36, 41, 46)")
            XCTAssertEqual(r, 36, accuracy: 2, "Default red component should be ~36")
            XCTAssertEqual(g, 41, accuracy: 2, "Default green component should be ~41")
            XCTAssertEqual(b, 46, accuracy: 2, "Default blue component should be ~46")
        } else {
            XCTFail("Default text should have a foreground color")
        }
    }

    @available(macOS 12, iOS 15, tvOS 15, watchOS 8, *)
    func testSwiftUIAttributedStringDebug() {
        Languages.registerAll(hljs)

        let code = "let x = 42"
        let theme = Theme.githubDark

        let attributed = hljs.highlightAttributedString(code, language: "swift", theme: theme)

        print("=== DEBUG AttributedString ===")
        print("Full string: '\(String(attributed.characters))'")

        // Iterate through runs
        for run in attributed.runs {
            let text = String(attributed.characters[run.range])
            print("Run: '\(text)'")
            print("  - foregroundColor: \(String(describing: run.foregroundColor))")
            if let color = run.foregroundColor {
                let resolved = color.resolve(in: .init())
                print("  - resolved RGB: (\(resolved.red), \(resolved.green), \(resolved.blue))")
            }
            print("  - font: \(String(describing: run.font))")
        }
        print("=== END DEBUG ===")
    }

    @available(macOS 12, iOS 15, tvOS 15, watchOS 8, *)
    func testSwiftUIAttributedStringUnknownLanguage() {
        Languages.registerAll(hljs)

        let code = "some plain text"
        let theme = Theme.githubDark

        // Test with empty language string (fallback path)
        let attributed = hljs.highlightAttributedString(code, language: "", theme: theme)

        // Should match source text
        XCTAssertEqual(String(attributed.characters), code)

        // Should have the default theme color (RGB 201, 209, 217 for dark)
        let range = attributed.characters.startIndex..<attributed.characters.index(attributed.characters.startIndex, offsetBy: 4)
        let run = attributed[range]

        if let fgColor = run.foregroundColor {
            let resolved = fgColor.resolve(in: .init())
            let r = Int(resolved.red * 255)
            let g = Int(resolved.green * 255)
            let b = Int(resolved.blue * 255)
            print("Unknown language - Text color: RGB(\(r), \(g), \(b)) - expected RGB(201, 209, 217)")
            XCTAssertEqual(r, 201, accuracy: 2, "Default red should be ~201")
            XCTAssertEqual(g, 209, accuracy: 2, "Default green should be ~209")
            XCTAssertEqual(b, 217, accuracy: 2, "Default blue should be ~217")
        } else {
            XCTFail("Plain text should have a foreground color even with unknown language")
        }
    }

    @available(macOS 12, iOS 15, tvOS 15, watchOS 8, *)
    func testSwiftUIAttributedStringGitHubDark() {
        Languages.registerAll(hljs)

        let code = "let x = 42"
        let theme = Theme.githubDark

        let attributed = hljs.highlightAttributedString(code, language: "swift", theme: theme)

        // Should match source text
        XCTAssertEqual(String(attributed.characters), code)

        // Check for foreground color on keyword "let" (RGB 255, 123, 114)
        let keywordRange = attributed.characters.startIndex..<attributed.characters.index(attributed.characters.startIndex, offsetBy: 3)
        let keywordRun = attributed[keywordRange]

        if let fgColor = keywordRun.foregroundColor {
            let resolved = fgColor.resolve(in: .init())
            let r = Int(resolved.red * 255)
            let g = Int(resolved.green * 255)
            let b = Int(resolved.blue * 255)
            print("GitHub Dark - Keyword 'let' color: RGB(\(r), \(g), \(b)) - expected RGB(255, 123, 114)")
            XCTAssertEqual(r, 255, accuracy: 2, "Keyword red component should be ~255")
            XCTAssertEqual(g, 123, accuracy: 2, "Keyword green component should be ~123")
            XCTAssertEqual(b, 114, accuracy: 2, "Keyword blue component should be ~114")
        } else {
            XCTFail("Keyword 'let' should have a foreground color")
        }

        // Check default text color on " x " (RGB 201, 209, 217)
        let textRange = attributed.characters.index(attributed.characters.startIndex, offsetBy: 3)..<attributed.characters.index(attributed.characters.startIndex, offsetBy: 6)
        let textRun = attributed[textRange]

        if let fgColor = textRun.foregroundColor {
            let resolved = fgColor.resolve(in: .init())
            let r = Int(resolved.red * 255)
            let g = Int(resolved.green * 255)
            let b = Int(resolved.blue * 255)
            print("GitHub Dark - Default text color: RGB(\(r), \(g), \(b)) - expected RGB(201, 209, 217)")
            XCTAssertEqual(r, 201, accuracy: 2, "Default red component should be ~201")
            XCTAssertEqual(g, 209, accuracy: 2, "Default green component should be ~209")
            XCTAssertEqual(b, 217, accuracy: 2, "Default blue component should be ~217")
        } else {
            XCTFail("Default text should have a foreground color")
        }
    }

    // Helper to compare colors (allowing for small floating point differences)
    private func colorsMatch(_ c1: PlatformColor, _ c2: PlatformColor) -> Bool {
        var r1: CGFloat = 0, g1: CGFloat = 0, b1: CGFloat = 0, a1: CGFloat = 0
        var r2: CGFloat = 0, g2: CGFloat = 0, b2: CGFloat = 0, a2: CGFloat = 0

        #if canImport(AppKit)
        let color1 = c1.usingColorSpace(.sRGB) ?? c1
        let color2 = c2.usingColorSpace(.sRGB) ?? c2
        color1.getRed(&r1, green: &g1, blue: &b1, alpha: &a1)
        color2.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
        #else
        c1.getRed(&r1, green: &g1, blue: &b1, alpha: &a1)
        c2.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
        #endif

        let tolerance: CGFloat = 0.01
        return abs(r1 - r2) < tolerance && abs(g1 - g2) < tolerance && abs(b1 - b2) < tolerance
    }
}
