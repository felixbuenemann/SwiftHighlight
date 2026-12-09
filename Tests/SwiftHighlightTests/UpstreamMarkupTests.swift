import Foundation
import XCTest
@testable import SwiftHighlight

final class UpstreamMarkupTests: XCTestCase {
    func testUpstreamMarkupFixtures() throws {
        guard let checkout = ProcessInfo.processInfo.environment["HIGHLIGHT_JS_CHECKOUT"] else {
            throw XCTSkip("Set HIGHLIGHT_JS_CHECKOUT to run the highlight.js markup fixtures.")
        }

        let markup = URL(fileURLWithPath: checkout, isDirectory: true)
            .appendingPathComponent("test/markup", isDirectory: true)
        let files = FileManager.default
        let languageFolders = try files.contentsOfDirectory(at: markup, includingPropertiesForKeys: [.isDirectoryKey])
            .filter { try $0.resourceValues(forKeys: [.isDirectoryKey]).isDirectory == true }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }
        let highlighter = HighlightJS()
        Languages.registerAll(highlighter)
        let expectedSuffix = ".expect.txt"
        var fixtureCount = 0

        for folder in languageFolders {
            let language = folder.lastPathComponent
            let expectations = try files.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)
                .filter { $0.lastPathComponent.hasSuffix(expectedSuffix) && !$0.lastPathComponent.hasSuffix(".skip.expect.txt") }
                .sorted { $0.lastPathComponent < $1.lastPathComponent }
            for expectedFile in expectations {
                let fixture = String(expectedFile.lastPathComponent.dropLast(expectedSuffix.count))
                let sourceFile = folder.appendingPathComponent(fixture + ".txt")
                let source = try String(contentsOf: sourceFile, encoding: .utf8)
                let expected = try String(contentsOf: expectedFile, encoding: .utf8)
                let actual = highlighter.highlight(source, language: language).value
                XCTAssertEqual(
                    actual.trimmingCharacters(in: .whitespacesAndNewlines),
                    expected.trimmingCharacters(in: .whitespacesAndNewlines),
                    "\(language)/\(fixture)"
                )
                fixtureCount += 1
            }
        }

        XCTAssertGreaterThan(fixtureCount, 0)
    }
}
