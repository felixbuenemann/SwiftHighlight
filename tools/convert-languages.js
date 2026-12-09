#!/usr/bin/env node

// Generate a Swift grammar from the actual highlight.js source modules.
// Usage: node tools/convert-languages.js [--source <src>] [--output <dir>] <language ... | --list | --all>
const fs = require('node:fs');
const path = require('node:path');
const { registerHooks } = require('node:module');
const { fileURLToPath, pathToFileURL } = require('node:url');

const patternFields = new Set(['begin', 'end', 'match', 'beforeMatch', 'illegal']);
const scopeFields = new Set(['scope', 'beginScope', 'endScope']);
const booleanFields = new Set([
    'endsParent', 'endsWithParent', 'excludeBegin', 'excludeEnd', 'returnBegin', 'returnEnd', 'skip',
    'caseInsensitive', 'case_insensitive', 'unicodeRegex', 'disableAutodetect'
]);

function swiftString(value) {
    return '"' + value.replace(/["\\\x00-\x1f\x7f-\x9f\u2028\u2029]/g, character => {
        switch (character) {
            case '"': return '\\"';
            case '\\': return '\\\\';
            case '\n': return '\\n';
            case '\r': return '\\r';
            case '\t': return '\\t';
            default: return '\\u{' + character.codePointAt(0).toString(16) + '}';
        }
    }) + '"';
}

function swiftArray(values) {
    return '[' + values.map(swiftString).join(', ') + ']';
}

// ICU treats brackets inside character classes as set operators, and accepts
// Unicode code-point escapes as \x{...}. JS also allows bare literal braces.
function portablePattern(value) {
    const source = value instanceof RegExp ? value.source : value;
    let inClass = false;
    let pattern = '';
    for (let index = 0; index < source.length; index++) {
        const character = source[index];
        if (character === '\\') {
            const unicodeEscape = /^\\u\{([0-9a-fA-F]+)\}/.exec(source.slice(index));
            const propertyEscape = /^\\[pP]\{[^}]+\}/.exec(source.slice(index));
            if (unicodeEscape) {
                pattern += '\\x{' + unicodeEscape[1] + '}';
                index += unicodeEscape[0].length - 1;
            } else if (propertyEscape) {
                pattern += propertyEscape[0];
                index += propertyEscape[0].length - 1;
            } else {
                pattern += character + source[++index];
            }
        } else if (character === '[' && !inClass && source.startsWith('[^]', index)) {
            pattern += '[\\s\\S]';
            index += 2;
        } else if (character === '[' && !inClass && source.startsWith('[]', index)) {
            pattern += '(?!)';
            index++;
        } else if (character === '[') {
            pattern += inClass ? '\\[' : '[';
            inClass = true;
        } else if (character === ':' && inClass && source[index - 1] === '[') {
            pattern += '\\:';
        } else if (character === ']') {
            pattern += inClass ? ']' : '\\]';
            inClass = false;
        } else if (character === '{' && !inClass) {
            const quantifier = /^\{\d+(?:,\d*)?\}/.exec(source.slice(index));
            if (quantifier) {
                pattern += quantifier[0];
                index += quantifier[0].length - 1;
            } else {
                pattern += '\\{';
            }
        } else if (character === '}' && !inClass) {
            pattern += '\\}';
        } else {
            pattern += character;
        }
    }
    return pattern;
}

function swiftPattern(value) {
    if (Array.isArray(value)) return '.array([' + value.map(swiftPattern).join(', ') + '])';
    return '.regex(' + swiftString(portablePattern(value)) + ')';
}

function swiftKeywords(value, caseInsensitive) {
    if (typeof value === 'string' || Array.isArray(value)) value = { keyword: value };
    // JS's default \w is ASCII. Leave explicit grammar patterns intact.
    value = { $pattern: '[A-Za-z0-9_]+', ...value };

    // highlight.js lets later groups override earlier ones. Resolve overlap
    // before emitting a Swift dictionary, whose iteration order is unspecified.
    const seen = new Set();
    const entries = [];
    for (const [scope, words] of Object.entries(value).reverse()) {
        let encoded;
        if (scope === '$pattern') {
            encoded = swiftString(portablePattern(words));
        } else {
            const list = (Array.isArray(words) ? words : words.split(' ')).filter(word => {
                const spelling = word.split('|')[0];
                const key = caseInsensitive ? spelling.toLowerCase() : spelling;
                if (!key || seen.has(key)) return false;
                seen.add(key);
                return true;
            });
            encoded = Array.isArray(words) ? swiftArray(list) : swiftString(list.join(' '));
        }
        entries.push(swiftString(scope) + ': ' + encoded + ' as Any');
    }
    entries.reverse();
    return '.grouped(' + (entries.length ? '[' + entries.join(', ') + ']' : '[:]') + ')';
}

function swiftScope(value) {
    if (typeof value === 'string') return '.single(' + swiftString(value) + ')';
    const entries = Object.entries(value).filter(([, scope]) => typeof scope === 'string');
    return '.multi(' + (entries.length ? '[' + entries.map(([index, scope]) => index + ': ' + swiftString(scope)).join(', ') + ']' : '[:]') + ')';
}

function swiftCallback(callback) {
    const source = callback.toString();
    if (callback.name === 'COMMENT_BOUNDARY_CALLBACK') return 'GrammarCallbacks.bashComment';
    if (callback.name === 'VALUE_BOUNDARY_CALLBACK') return 'GrammarCallbacks.iniNumber';
    if (callback.name === 'LETTER_BOUNDARY_CALLBACK') return 'GrammarCallbacks.gcodeLetter';
    if (source.includes('NODE_START_BEFORE_RE')) return 'GrammarCallbacks.yamlNode';
    if (source.includes('hasClosingTag(match')) return 'GrammarCallbacks.jsxTag';
    if (source.includes('m.index !== 0')) return 'GrammarCallbacks.shebang';
    if (source.includes('resp.data._beginMatch = m[1] || m[2]')) return 'GrammarCallbacks.captureHeredocDelimiter';
    if (source.includes('resp.data._beginMatch = m[1]')) return 'GrammarCallbacks.captureDelimiter';
    if (source.includes('resp.data._beginMatch !== m[1]')) return 'GrammarCallbacks.matchDelimiter';
    if (source.includes('SYSTEM_SYMBOLS_SET.has(match[0])')) {
        return '{ match, response in if !mathematicaSystemSymbols.contains(match.fullMatch) { response.ignoreMatch() } }';
    }
    throw new Error('Unsupported grammar callback: ' + (callback.name || source));
}

function functionStem(name) {
    const stem = name.toLowerCase().replace(/[^a-z0-9]+/g, '_');
    return /^\d/.test(stem) ? 'lang' + stem : stem;
}

function typeStem(name) {
    const stem = name.replace(/(^|[^a-zA-Z0-9]+)(.)/g, (_, separator, letter) => letter.toUpperCase());
    return /^\d/.test(stem) ? 'Lang' + stem : stem;
}

function generateSwift(name, language, systemSymbols) {
    const caseInsensitive = language.caseInsensitive || language.case_insensitive;
    if (name === '1c') {
        // JS treats a preceding Cyrillic letter as a non-word character here.
        const number = language.contains.find(mode => mode.begin === String.raw`\b\d+(\.\d+)?`);
        if (number) number.begin = String.raw`(?<![A-Za-z0-9_])[0-9]+(\.[0-9]+)?`;
    }
    if (name === 'odin') {
        // The rune rule uses one JS UTF-16 code unit. ICU character classes
        // consume an entire scalar, so explicitly exclude supplementary ones.
        const rune = language.contains.find(mode => mode.match?.source === String.raw`'(?:\\(?:.|[0Uux][0-9A-Fa-f]{1,6})|[^\n\r'\\])'`);
        if (rune) rune.match = String.raw`'(?!\\?[\u{10000}-\u{10FFFF}])` + rune.match.source.slice(1);
    }
    const references = new Map();
    const keywordReferences = new Map();
    function visit(mode) {
        if (mode === 'self') return;
        const count = references.get(mode) || 0;
        references.set(mode, count + 1);
        if (count) return;
        if (mode.keywords && typeof mode.keywords === 'object') {
            keywordReferences.set(mode.keywords, (keywordReferences.get(mode.keywords) || 0) + 1);
        }
        for (const child of (mode.contains || []).flat()) visit(child);
        for (const variant of mode.variants || []) visit(variant);
        if (mode.starts) visit(mode.starts);
    }
    visit(language);
    const modeNames = new Map([[language, 'lang']]);
    for (const [mode, count] of references) {
        if (count > 1 && mode !== language) modeNames.set(mode, 'mode' + modeNames.size);
    }
    const keywordNames = new Map();
    for (const [keywords, count] of keywordReferences) {
        if (count > 1) keywordNames.set(keywords, 'keywords' + (keywordNames.size + 1));
    }

    function modeExpression(mode, indent) {
        if (modeNames.has(mode)) return modeNames.get(mode);
        return '{\n' + indent + '    let mode = Mode()\n'
            + properties(mode, 'mode', indent + '    ').join('\n')
            + '\n' + indent + '    return mode\n' + indent + '}()';
    }

    function properties(mode, receiver, indent) {
        const lines = [];
        const set = (key, value) => lines.push(indent + receiver + '.' + key + ' = ' + value);
        for (const [key, value] of Object.entries(mode)) {
            if (value === null && (key === 'className' || key === 'scope' && mode.className === undefined)) {
                // Preserve an explicit override of an inherited variant scope.
                set('scope', '.single("")');
                continue;
            }
            if (value === undefined || value === null) continue;
            if (patternFields.has(key)) {
                if (value !== '' && value !== false) set(key, swiftPattern(value));
            } else if (scopeFields.has(key) || key === 'className') {
                if (key !== 'scope' || mode.className === undefined) {
                    set(key === 'className' ? 'scope' : key, swiftScope(value));
                }
            } else if (booleanFields.has(key)) {
                set(key === 'case_insensitive' ? 'caseInsensitive' : key, String(value));
            } else if (key === 'name' || key === 'beginKeywords' || key === 'supersetOf') {
                set(key, swiftString(value));
            } else if (key === 'relevance') {
                set(key, String(value));
            } else if (key === 'keywords') {
                set(key, keywordNames.get(value) || swiftKeywords(value, caseInsensitive));
            } else if (key === 'aliases') {
                set(key, swiftArray(value));
            } else if (key === 'classNameAliases') {
                const aliases = Object.entries(value).map(([scope, alias]) => swiftString(scope) + ': ' + swiftString(alias));
                if (aliases.length) set(key, '[' + aliases.join(', ') + ']');
            } else if (key === 'subLanguage') {
                set(key, typeof value === 'string' ? '.single(' + swiftString(value) + ')' : '.multiple(' + swiftArray(value) + ')');
            } else if (key === 'contains' || key === 'variants') {
                const elements = value.flat().map(child => {
                    if (child === 'self' || child === mode) return indent + '    .selfReference,';
                    const expression = modeExpression(child, indent + '    ');
                    return indent + '    ' + (key === 'contains' ? '.mode(' + expression + ')' : expression) + ',';
                });
                set(key, elements.length ? '[\n' + elements.join('\n') + '\n' + indent + ']' : '[]');
            } else if (key === 'starts') {
                set(key, modeExpression(value, indent));
            } else if (key === 'on:begin' || key === 'on:end') {
                set(key === 'on:begin' ? 'onBegin' : 'onEnd', swiftCallback(value));
            } else if (!['binary', 'exports', 'label'].includes(key)) {
                throw new Error('Unsupported grammar field: ' + key);
            }
        }
        return lines;
    }

    const stem = functionStem(name);
    const lines = [
        '// Auto-generated from highlight.js',
        '// Language: ' + name,
        '',
        'import Foundation',
        '',
        '/// ' + name + ' language definition',
        'public func ' + stem + 'Language(_ hljs: HighlightJS) -> Language {',
        '    let lang = Language()'
    ];
    for (const reference of [...modeNames.values()].slice(1)) lines.push('    let ' + reference + ' = Mode()');
    for (const [value, reference] of keywordNames) {
        lines.push('    let ' + reference + ': Keywords = ' + swiftKeywords(value, caseInsensitive));
    }
    for (const [mode, reference] of modeNames) lines.push('', ...properties(mode, reference, '    '));
    lines.push(
        '',
        '    return lang',
        '}',
        '',
        '/// Register ' + name + ' language',
        'public extension HighlightJS {',
        '    func register' + typeStem(name) + '() {',
        '        registerLanguage(' + swiftString(name) + ', definition: ' + stem + 'Language)',
        '    }',
        '}',
        ''
    );
    if (systemSymbols) {
        lines.push('private let mathematicaSystemSymbols = Set("""');
        for (let index = 0; index < systemSymbols.length; index += 8) {
            lines.push(systemSymbols.slice(index, index + 8).join(' '));
        }
        lines.push('""".split(whereSeparator: \\.isWhitespace).map(String.init))', '');
    }
    return lines.join('\n');
}

function main(args) {
    let source = path.resolve(__dirname, '../../highlight.js/src');
    let output = path.resolve(__dirname, '../Sources/SwiftHighlight/Languages');
    const names = [];
    for (let index = 0; index < args.length; index++) {
        const option = args[index];
        if (option === '--source' || option === '--output') {
            const value = args[++index];
            if (!value) throw new Error('Missing path for ' + option);
            if (option === '--source') source = path.resolve(value);
            else output = path.resolve(value);
        } else {
            names.push(option);
        }
    }
    if (!names.length || names.includes('--help')) {
        console.log('Usage: node tools/convert-languages.js [--source <src>] [--output <dir>] <language ... | --list | --all>');
        return;
    }

    source = fs.realpathSync(source);
    const sourceURL = pathToFileURL(source + path.sep).href;
    registerHooks({
        resolve(specifier, context, next) {
            try {
                return next(specifier, context);
            } catch (error) {
                if (error.code !== 'ERR_MODULE_NOT_FOUND' || !context.parentURL?.startsWith(sourceURL)
                        || !specifier.startsWith('.') || path.extname(specifier)) throw error;
                return next(specifier + '.js', context);
            }
        },
        load(url, context, next) {
            if (url.startsWith(sourceURL) && url.endsWith('.js')) {
                return { format: 'module', source: fs.readFileSync(fileURLToPath(url)), shortCircuit: true };
            }
            return next(url, context);
        }
    });

    const languageDirectory = path.join(source, 'languages');
    const available = fs.readdirSync(languageDirectory).filter(file => file.endsWith('.js')).map(file => file.slice(0, -3));
    if (names.includes('--list')) {
        console.log(available.join('\n'));
        return;
    }

    const regex = require(path.join(source, 'lib/regex.js'));
    const { inherit } = require(path.join(source, 'lib/utils.js'));
    const modes = require(path.join(source, 'lib/modes.js'));
    const hljs = { ...modes, regex, inherit };
    fs.mkdirSync(output, { recursive: true });
    const generateAll = names.includes('--all');
    for (const name of generateAll ? available : names) {
        try {
            if (!available.includes(name)) throw new Error('Unknown language');
            const definition = require(path.join(languageDirectory, name + '.js')).default;
            const symbols = name === 'mathematica'
                ? require(path.join(languageDirectory, 'lib/mathematica.js')).SYSTEM_SYMBOLS
                : undefined;
            fs.writeFileSync(path.join(output, typeStem(name) + '.swift'), generateSwift(name, definition(hljs), symbols));
        } catch (error) {
            process.exitCode = 1;
            console.error(name + ': ' + error.message);
        }
    }
}

main(process.argv.slice(2));
