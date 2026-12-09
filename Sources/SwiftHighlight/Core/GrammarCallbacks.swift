import Foundation

/// Swift counterparts of the callbacks used by the generated grammars.
enum GrammarCallbacks {
    static func shebang(_ match: MatchData, _ response: Response) {
        if match.index != 0 { response.ignoreMatch() }
    }

    static func captureDelimiter(_ match: MatchData, _ response: Response) {
        response.data["_beginMatch"] = match.group(1)
    }

    static func captureHeredocDelimiter(_ match: MatchData, _ response: Response) {
        response.data["_beginMatch"] = match.group(1) ?? match.group(2)
    }

    static func matchDelimiter(_ match: MatchData, _ response: Response) {
        if response.data["_beginMatch"] as? String != match.group(1) {
            response.ignoreMatch()
        }
    }

    static func bashComment(_ match: MatchData, _ response: Response) {
        guard match.index > 0 else { return }
        let preceding = (match.input as NSString).character(at: match.index - 1)
        if preceding != 0xFEFF,
           UnicodeScalar(preceding).map(CharacterSet.whitespacesAndNewlines.contains) != true {
            response.ignoreMatch()
        }
    }

    static func gcodeLetter(_ match: MatchData, _ response: Response) {
        guard match.index > 0 else { return }
        let preceding = (match.input as NSString).character(at: match.index - 1)
        if !(48...57).contains(preceding), preceding != 95 { response.ignoreMatch() }
    }

    static func iniNumber(_ match: MatchData, _ response: Response) {
        let input = match.input as NSString
        if match.index > 0 {
            let preceding = input.character(at: match.index - 1)
            if (48...57).contains(preceding) || (65...90).contains(preceding)
                || (97...122).contains(preceding) || preceding == 95 || preceding == 46 {
                response.ignoreMatch()
                return
            }
        }

        let end = match.index + match.fullMatch.utf16.count
        if end + 1 < input.length, input.character(at: end) == 46,
           (48...57).contains(input.character(at: end + 1)) {
            response.ignoreMatch()
        }
    }

    private static let yamlNodeStart = try! NSRegularExpression(
        pattern: #"(?:^[ \t]*|[-?:][ \t]+|[\[{,][ \t]*|(?:^|\s)!\S*[ \t]+)$"#
    )

    static func yamlNode(_ match: MatchData, _ response: Response) {
        let start = max(0, match.index - 128)
        let input = match.input as NSString
        let prefix = input.substring(with: NSRange(location: start, length: match.index - start))
        let line = (prefix as NSString).range(of: "\n", options: .backwards)
        let lastLine = line.location == NSNotFound ? prefix : (prefix as NSString).substring(from: NSMaxRange(line))
        if yamlNodeStart.firstMatch(in: lastLine, range: NSRange(location: 0, length: lastLine.utf16.count)) == nil {
            response.ignoreMatch()
        }
    }

    private static let jsxTypeSuffix = try! NSRegularExpression(pattern: #"^(?:\s*=|\s+extends\s+)"#)

    static func jsxTag(_ match: MatchData, _ response: Response) {
        let input = match.input as NSString
        let end = match.index + match.fullMatch.utf16.count
        guard end < input.length else { return }
        let next = input.character(at: end)
        let remaining = NSRange(location: end, length: input.length - end)
        if next == 60 || next == 44
            || (next == 62 && input.range(of: "</" + match.fullMatch.dropFirst(), range: remaining).location == NSNotFound)
            || jsxTypeSuffix.firstMatch(in: match.input, range: remaining)?.range.location == end {
            response.ignoreMatch()
        }
    }
}
