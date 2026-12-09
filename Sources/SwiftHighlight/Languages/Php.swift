// Auto-generated from highlight.js
// Language: php

import Foundation

/// php language definition
public func phpLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["__CLASS__", "__DIR__", "__FILE__", "__FUNCTION__", "__COMPILER_HALT_OFFSET__", "__LINE__", "__METHOD__", "__NAMESPACE__", "__TRAIT__", "die", "echo", "exit", "include", "include_once", "print", "require", "require_once", "array", "abstract", "and", "as", "binary", "bool", "boolean", "break", "callable", "case", "catch", "class", "clone", "const", "continue", "declare", "default", "do", "double", "else", "elseif", "empty", "enddeclare", "endfor", "endforeach", "endif", "endswitch", "endwhile", "enum", "eval", "extends", "final", "finally", "float", "for", "foreach", "from", "global", "goto", "if", "implements", "instanceof", "insteadof", "int", "integer", "interface", "isset", "iterable", "list", "match|0", "mixed", "new", "never", "object", "or", "private", "protected", "public", "readonly", "real", "return", "string", "switch", "throw", "trait", "try", "unset", "use", "var", "void", "while", "xor", "yield"] as Any, "literal": ["false", "FALSE", "null", "NULL", "true", "TRUE"] as Any, "built_in": ["Error|0", "AppendIterator", "ArgumentCountError", "ArithmeticError", "ArrayIterator", "ArrayObject", "AssertionError", "BadFunctionCallException", "BadMethodCallException", "CachingIterator", "CallbackFilterIterator", "CompileError", "Countable", "DirectoryIterator", "DivisionByZeroError", "DomainException", "EmptyIterator", "ErrorException", "Exception", "FilesystemIterator", "FilterIterator", "GlobIterator", "InfiniteIterator", "InvalidArgumentException", "IteratorIterator", "LengthException", "LimitIterator", "LogicException", "MultipleIterator", "NoRewindIterator", "OutOfBoundsException", "OutOfRangeException", "OuterIterator", "OverflowException", "ParentIterator", "ParseError", "RangeException", "RecursiveArrayIterator", "RecursiveCachingIterator", "RecursiveCallbackFilterIterator", "RecursiveDirectoryIterator", "RecursiveFilterIterator", "RecursiveIterator", "RecursiveIteratorIterator", "RecursiveRegexIterator", "RecursiveTreeIterator", "RegexIterator", "RuntimeException", "SeekableIterator", "SplDoublyLinkedList", "SplFileInfo", "SplFileObject", "SplFixedArray", "SplHeap", "SplMaxHeap", "SplMinHeap", "SplObjectStorage", "SplObserver", "SplPriorityQueue", "SplQueue", "SplStack", "SplSubject", "SplTempFileObject", "TypeError", "UnderflowException", "UnexpectedValueException", "UnhandledMatchError", "ArrayAccess", "BackedEnum", "Closure", "Fiber", "Generator", "Iterator", "IteratorAggregate", "Serializable", "Stringable", "Throwable", "Traversable", "UnitEnum", "WeakReference", "WeakMap", "Directory", "__PHP_Incomplete_Class", "parent", "php_user_filter", "self", "static", "stdClass"] as Any])

    lang.caseInsensitive = false
    lang.keywords = keywords1
    lang.contains = [
        .mode(mode1),
        .mode(mode6),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*")
            mode.end = .regex("\\*/")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("doctag")
                    mode.match = .regex("@[A-Za-z]+")
                    return mode
                }()),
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
            mode.match = .regex("__halt_compiler\\(\\);")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "__halt_compiler" as Any])
            mode.starts = {
                let mode = Mode()
                mode.scope = .single("comment")
                mode.end = .regex("\\b\\B")
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.match = .regex("\\?>")
                        mode.scope = .single("meta")
                        mode.endsParent = true
                        return mode
                    }()),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("<\\?php")
                    mode.relevance = 10
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("<\\?=")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("<\\?")
                    mode.relevance = 0.1
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\?>")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable.language")
            mode.match = .regex("\\$this\\b")
            return mode
        }()),
        .mode(mode12),
        .mode(mode13),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("const"), .regex("\\s"), .regex("[a-zA-Z_\\x7f-\\xff][a-zA-Z0-9_\\x7f-\\xff]*(?![A-Za-z0-9])(?![$])")])
            mode.scope = .multi([1: "keyword", 3: "variable.constant"])
            return mode
        }()),
        .mode(mode11),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.relevance = 0
            mode.beginKeywords = "fn function"
            mode.end = .regex("[;{]")
            mode.excludeEnd = true
            mode.illegal = .regex("[$%\\[]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "use"
                    return mode
                }()),
                .mode(mode14),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("=>")
                    mode.endsParent = true
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.keywords = keywords1
                    mode.contains = [
                        .selfReference,
                        .mode(mode1),
                        .mode(mode12),
                        .mode(mode3),
                        .mode(mode4),
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode7),
                        .mode(mode10),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.beginKeywords = "enum"
                    mode.illegal = .regex("[($\"]")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.beginKeywords = "class interface trait"
                    mode.illegal = .regex("[\\:($\"]")
                    return mode
                }(),
            ]
            mode.relevance = 0
            mode.end = .regex("\\{")
            mode.excludeEnd = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.beginKeywords = "extends implements"
                    return mode
                }()),
                .mode(mode14),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "namespace"
            mode.relevance = 0
            mode.end = .regex(";")
            mode.illegal = .regex("[.']")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title.class")
                    mode.begin = .regex("[a-zA-Z_]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "use"
            mode.relevance = 0
            mode.end = .regex(";")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.match = .regex("\\b(as|const|function)\\b")
                    mode.scope = .single("keyword")
                    return mode
                }()),
                .mode(mode14),
            ]
            return mode
        }()),
        .mode(mode7),
        .mode(mode10),
    ]

    mode1.begin = .regex("#\\[\\s*\\\\?(?:(\\\\?[A-Z][a-z0-9_\\x7f-\\xff]+|\\\\?[A-Z]+(?=[A-Z][a-z0-9_\\x7f-\\xff])){1,}(?![A-Za-z0-9])(?![$])|[A-Z]+(?![A-Za-z0-9])(?![$]))")
    mode1.beginScope = .single("meta")
    mode1.end = .regex("\\]")
    mode1.endScope = .single("meta")
    mode1.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "literal": ["false", "null", "true"] as Any, "keyword": ["new", "array"] as Any])
    mode1.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\[")
            mode.end = .regex("\\]")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "literal": ["false", "null", "true"] as Any, "keyword": ["new", "array"] as Any])
            mode.contains = [
                .selfReference,
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
                .mode(mode10),
                .mode(mode11),
            ]
            return mode
        }()),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode7),
        .mode(mode10),
        .mode(mode11),
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("(\\\\?[A-Z][a-z0-9_\\x7f-\\xff]+|\\\\?[A-Z]+(?=[A-Z][a-z0-9_\\x7f-\\xff])){1,}(?![A-Za-z0-9])(?![$])")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .regex("[A-Z]+(?![A-Za-z0-9])(?![$])")
                    return mode
                }(),
            ]
            return mode
        }()),
    ]

    mode2.scope = .single("attr")
    mode2.match = .regex("[a-zA-Z_\\x7f-\\xff][a-zA-Z0-9_\\x7f-\\xff]*(?![A-Za-z0-9])(?![$])(?=:)(?=(?!::))")

    mode3.variants = [
        {
            let mode = Mode()
            mode.match = .array([.regex("::(?=(?!class\\b))"), .regex("[a-zA-Z_\\x7f-\\xff][a-zA-Z0-9_\\x7f-\\xff]*(?![A-Za-z0-9])(?![$])\\b(?!\\()")])
            mode.scope = .multi([2: "variable.constant"])
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .array([.regex("::"), .regex("class")])
            mode.scope = .multi([2: "variable.language"])
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .array([.regex("(\\\\?[A-Z][a-z0-9_\\x7f-\\xff]+|\\\\?[A-Z]+(?=[A-Z][a-z0-9_\\x7f-\\xff])){1,}(?![A-Za-z0-9])(?![$])"), .regex("::(?=(?!class\\b))"), .regex("[a-zA-Z_\\x7f-\\xff][a-zA-Z0-9_\\x7f-\\xff]*(?![A-Za-z0-9])(?![$])\\b(?!\\()")])
            mode.scope = .multi([1: "title.class", 3: "variable.constant"])
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .array([.regex("(\\\\?[A-Z][a-z0-9_\\x7f-\\xff]+|\\\\?[A-Z]+(?=[A-Z][a-z0-9_\\x7f-\\xff])){1,}(?![A-Za-z0-9])(?![$])"), .regex("::(?=(?!class\\b))")])
            mode.scope = .multi([1: "title.class"])
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .array([.regex("(\\\\?[A-Z][a-z0-9_\\x7f-\\xff]+|\\\\?[A-Z]+(?=[A-Z][a-z0-9_\\x7f-\\xff])){1,}(?![A-Za-z0-9])(?![$])"), .regex("::"), .regex("class")])
            mode.scope = .multi([1: "title.class", 3: "variable.language"])
            return mode
        }(),
    ]

    mode4.scope = .single("comment")
    mode4.begin = .regex("/\\*")
    mode4.end = .regex("\\*/")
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

    mode5.scope = .single("comment")
    mode5.begin = .regex("//")
    mode5.end = .regex("$|(?=\\?>)")
    mode5.contains = [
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

    mode6.scope = .single("comment")
    mode6.begin = .regex("#")
    mode6.end = .regex("$|(?=\\?>)")
    mode6.contains = [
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

    mode7.scope = .single("string")
    mode7.variants = [
        {
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode(mode8),
                .mode(mode9),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.contains = [
                .mode(mode8),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("<<<[ \\t]*(?:(\\w+)|\"(\\w+)\")\\n")
            mode.end = .regex("[ \\t]*(\\w+)\\b")
            mode.contains = [
                .mode(mode8),
                .mode(mode9),
            ]
            mode.onBegin = GrammarCallbacks.captureHeredocDelimiter
            mode.onEnd = GrammarCallbacks.matchDelimiter
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("<<<[ \\t]*'(\\w+)'\\n")
            mode.end = .regex("[ \\t]*(\\w+)\\b")
            mode.onBegin = GrammarCallbacks.captureDelimiter
            mode.onEnd = GrammarCallbacks.matchDelimiter
            return mode
        }(),
    ]

    mode8.begin = .regex("\\\\[\\s\\S]")
    mode8.relevance = 0

    mode9.scope = .single("subst")
    mode9.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\w+")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\{\\$")
            mode.end = .regex("\\}")
            return mode
        }(),
    ]

    mode10.scope = .single("number")
    mode10.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[bB][01]+(?:_[01]+)*\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[oO][0-7]+(?:_[0-7]+)*\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b0[xX][\\da-fA-F]+(?:_[\\da-fA-F]+)*\\b")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(?:\\b\\d+(?:_\\d+)*(\\.(?:\\d+(?:_\\d+)*))?|\\B\\.\\d+)(?:[eE][+-]?\\d+)?")
            return mode
        }(),
    ]
    mode10.relevance = 0

    mode11.variants = [
        {
            let mode = Mode()
            mode.match = .array([.regex("new"), .regex("[ \t\n]+"), .regex("(?!Error\\b|AppendIterator\\b|ArgumentCountError\\b|ArithmeticError\\b|ArrayIterator\\b|ArrayObject\\b|AssertionError\\b|BadFunctionCallException\\b|BadMethodCallException\\b|CachingIterator\\b|CallbackFilterIterator\\b|CompileError\\b|Countable\\b|DirectoryIterator\\b|DivisionByZeroError\\b|DomainException\\b|EmptyIterator\\b|ErrorException\\b|Exception\\b|FilesystemIterator\\b|FilterIterator\\b|GlobIterator\\b|InfiniteIterator\\b|InvalidArgumentException\\b|IteratorIterator\\b|LengthException\\b|LimitIterator\\b|LogicException\\b|MultipleIterator\\b|NoRewindIterator\\b|OutOfBoundsException\\b|OutOfRangeException\\b|OuterIterator\\b|OverflowException\\b|ParentIterator\\b|ParseError\\b|RangeException\\b|RecursiveArrayIterator\\b|RecursiveCachingIterator\\b|RecursiveCallbackFilterIterator\\b|RecursiveDirectoryIterator\\b|RecursiveFilterIterator\\b|RecursiveIterator\\b|RecursiveIteratorIterator\\b|RecursiveRegexIterator\\b|RecursiveTreeIterator\\b|RegexIterator\\b|RuntimeException\\b|SeekableIterator\\b|SplDoublyLinkedList\\b|SplFileInfo\\b|SplFileObject\\b|SplFixedArray\\b|SplHeap\\b|SplMaxHeap\\b|SplMinHeap\\b|SplObjectStorage\\b|SplObserver\\b|SplPriorityQueue\\b|SplQueue\\b|SplStack\\b|SplSubject\\b|SplTempFileObject\\b|TypeError\\b|UnderflowException\\b|UnexpectedValueException\\b|UnhandledMatchError\\b|ArrayAccess\\b|BackedEnum\\b|Closure\\b|Fiber\\b|Generator\\b|Iterator\\b|IteratorAggregate\\b|Serializable\\b|Stringable\\b|Throwable\\b|Traversable\\b|UnitEnum\\b|WeakReference\\b|WeakMap\\b|Directory\\b|__PHP_Incomplete_Class\\b|parent\\b|php_user_filter\\b|self\\b|static\\b|stdClass\\b)"), .regex("(\\\\?[A-Z][a-z0-9_\\x7f-\\xff]+|\\\\?[A-Z]+(?=[A-Z][a-z0-9_\\x7f-\\xff])){1,}(?![A-Za-z0-9])(?![$])")])
            mode.scope = .multi([1: "keyword", 4: "title.class"])
            return mode
        }(),
    ]

    mode12.scope = .single("variable")
    mode12.match = .regex("\\$+[a-zA-Z_\\x7f-\\xff][a-zA-Z0-9_\\x7f-\\xff]*(?![A-Za-z0-9])(?![$])")

    mode13.relevance = 0
    mode13.match = .array([.regex("\\b"), .regex("(?!fn\\b|function\\b|__CLASS__\\b|__DIR__\\b|__FILE__\\b|__FUNCTION__\\b|__COMPILER_HALT_OFFSET__\\b|__LINE__\\b|__METHOD__\\b|__NAMESPACE__\\b|__TRAIT__\\b|die\\b|echo\\b|exit\\b|include\\b|include_once\\b|print\\b|require\\b|require_once\\b|array\\b|abstract\\b|and\\b|as\\b|binary\\b|bool\\b|boolean\\b|break\\b|callable\\b|case\\b|catch\\b|class\\b|clone\\b|const\\b|continue\\b|declare\\b|default\\b|do\\b|double\\b|else\\b|elseif\\b|empty\\b|enddeclare\\b|endfor\\b|endforeach\\b|endif\\b|endswitch\\b|endwhile\\b|enum\\b|eval\\b|extends\\b|final\\b|finally\\b|float\\b|for\\b|foreach\\b|from\\b|global\\b|goto\\b|if\\b|implements\\b|instanceof\\b|insteadof\\b|int\\b|integer\\b|interface\\b|isset\\b|iterable\\b|list\\b|match\\b|mixed\\b|new\\b|never\\b|object\\b|or\\b|private\\b|protected\\b|public\\b|readonly\\b|real\\b|return\\b|string\\b|switch\\b|throw\\b|trait\\b|try\\b|unset\\b|use\\b|var\\b|void\\b|while\\b|xor\\b|yield|Error\\b|AppendIterator\\b|ArgumentCountError\\b|ArithmeticError\\b|ArrayIterator\\b|ArrayObject\\b|AssertionError\\b|BadFunctionCallException\\b|BadMethodCallException\\b|CachingIterator\\b|CallbackFilterIterator\\b|CompileError\\b|Countable\\b|DirectoryIterator\\b|DivisionByZeroError\\b|DomainException\\b|EmptyIterator\\b|ErrorException\\b|Exception\\b|FilesystemIterator\\b|FilterIterator\\b|GlobIterator\\b|InfiniteIterator\\b|InvalidArgumentException\\b|IteratorIterator\\b|LengthException\\b|LimitIterator\\b|LogicException\\b|MultipleIterator\\b|NoRewindIterator\\b|OutOfBoundsException\\b|OutOfRangeException\\b|OuterIterator\\b|OverflowException\\b|ParentIterator\\b|ParseError\\b|RangeException\\b|RecursiveArrayIterator\\b|RecursiveCachingIterator\\b|RecursiveCallbackFilterIterator\\b|RecursiveDirectoryIterator\\b|RecursiveFilterIterator\\b|RecursiveIterator\\b|RecursiveIteratorIterator\\b|RecursiveRegexIterator\\b|RecursiveTreeIterator\\b|RegexIterator\\b|RuntimeException\\b|SeekableIterator\\b|SplDoublyLinkedList\\b|SplFileInfo\\b|SplFileObject\\b|SplFixedArray\\b|SplHeap\\b|SplMaxHeap\\b|SplMinHeap\\b|SplObjectStorage\\b|SplObserver\\b|SplPriorityQueue\\b|SplQueue\\b|SplStack\\b|SplSubject\\b|SplTempFileObject\\b|TypeError\\b|UnderflowException\\b|UnexpectedValueException\\b|UnhandledMatchError\\b|ArrayAccess\\b|BackedEnum\\b|Closure\\b|Fiber\\b|Generator\\b|Iterator\\b|IteratorAggregate\\b|Serializable\\b|Stringable\\b|Throwable\\b|Traversable\\b|UnitEnum\\b|WeakReference\\b|WeakMap\\b|Directory\\b|__PHP_Incomplete_Class\\b|parent\\b|php_user_filter\\b|self\\b|static\\b|stdClass\\b)"), .regex("[a-zA-Z_\\x7f-\\xff][a-zA-Z0-9_\\x7f-\\xff]*(?![A-Za-z0-9])(?![$])"), .regex("[ \t\n]*"), .regex("(?=(?=\\())")])
    mode13.scope = .multi([3: "title.function.invoke"])
    mode13.contains = [
        .mode({
            let mode = Mode()
            mode.relevance = 0
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode2),
                .mode(mode12),
                .mode(mode3),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
                .mode(mode7),
                .mode(mode10),
                .mode(mode11),
                .mode(mode13),
            ]
            return mode
        }()),
    ]

    mode14.scope = .single("title")
    mode14.begin = .regex("[a-zA-Z_]\\w*")
    mode14.relevance = 0

    return lang
}

/// Register php language
public extension HighlightJS {
    func registerPhp() {
        registerLanguage("php", definition: phpLanguage)
    }
}
