// Auto-generated from highlight.js
// Language: julia

import Foundation

/// julia language definition
public func juliaLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z_\\u00A1-\\uFFFF][A-Za-z_0-9\\u00A1-\\uFFFF]*" as Any, "keyword": ["baremodule", "begin", "break", "catch", "ccall", "const", "continue", "do", "else", "elseif", "end", "export", "finally", "for", "function", "global", "if", "import", "in", "isa", "let", "local", "macro", "module", "quote", "return", "try", "using", "where", "while"] as Any, "literal": ["ARGS", "C_NULL", "DEPOT_PATH", "ENDIAN_BOM", "ENV", "Inf", "Inf16", "Inf32", "Inf64", "InsertionSort", "LOAD_PATH", "MergeSort", "NaN", "NaN16", "NaN32", "NaN64", "PROGRAM_FILE", "QuickSort", "RoundDown", "RoundFromZero", "RoundNearest", "RoundNearestTiesAway", "RoundNearestTiesUp", "RoundToZero", "RoundUp", "VERSION|0", "devnull", "false", "im", "missing", "nothing", "pi", "stderr", "stdin", "stdout", "true", "undef", "π", "ℯ"] as Any, "built_in": ["AbstractArray", "AbstractChannel", "AbstractChar", "AbstractDict", "AbstractDisplay", "AbstractFloat", "AbstractIrrational", "AbstractMatrix", "AbstractRange", "AbstractSet", "AbstractString", "AbstractUnitRange", "AbstractVecOrMat", "AbstractVector", "Any", "ArgumentError", "Array", "AssertionError", "BigFloat", "BigInt", "BitArray", "BitMatrix", "BitSet", "BitVector", "Bool", "BoundsError", "CapturedException", "CartesianIndex", "CartesianIndices", "Cchar", "Cdouble", "Cfloat", "Channel", "Char", "Cint", "Cintmax_t", "Clong", "Clonglong", "Cmd", "Colon", "Complex", "ComplexF16", "ComplexF32", "ComplexF64", "CompositeException", "Condition", "Cptrdiff_t", "Cshort", "Csize_t", "Cssize_t", "Cstring", "Cuchar", "Cuint", "Cuintmax_t", "Culong", "Culonglong", "Cushort", "Cvoid", "Cwchar_t", "Cwstring", "DataType", "DenseArray", "DenseMatrix", "DenseVecOrMat", "DenseVector", "Dict", "DimensionMismatch", "Dims", "DivideError", "DomainError", "EOFError", "Enum", "ErrorException", "Exception", "ExponentialBackOff", "Expr", "Float16", "Float32", "Float64", "Function", "GlobalRef", "HTML", "IO", "IOBuffer", "IOContext", "IOStream", "IdDict", "IndexCartesian", "IndexLinear", "IndexStyle", "InexactError", "InitError", "Int", "Int128", "Int16", "Int32", "Int64", "Int8", "Integer", "InterruptException", "InvalidStateException", "Irrational", "KeyError", "LinRange", "LineNumberNode", "LinearIndices", "LoadError", "MIME", "Matrix", "Method", "MethodError", "Missing", "MissingException", "Module", "NTuple", "NamedTuple", "Nothing", "Number", "OrdinalRange", "OutOfMemoryError", "OverflowError", "Pair", "PartialQuickSort", "PermutedDimsArray", "Pipe", "ProcessFailedException", "Ptr", "QuoteNode", "Rational", "RawFD", "ReadOnlyMemoryError", "Real", "ReentrantLock", "Ref", "Regex", "RegexMatch", "RoundingMode", "SegmentationFault", "Set", "Signed", "Some", "StackOverflowError", "StepRange", "StepRangeLen", "StridedArray", "StridedMatrix", "StridedVecOrMat", "StridedVector", "String", "StringIndexError", "SubArray", "SubString", "SubstitutionString", "Symbol", "SystemError", "Task", "TaskFailedException", "Text", "TextDisplay", "Timer", "Tuple", "Type", "TypeError", "TypeVar", "UInt", "UInt128", "UInt16", "UInt32", "UInt64", "UInt8", "UndefInitializer", "UndefKeywordError", "UndefRefError", "UndefVarError", "Union", "UnionAll", "UnitRange", "Unsigned", "Val", "Vararg", "VecElement", "VecOrMat", "Vector", "VersionNumber", "WeakKeyDict", "WeakRef"] as Any])

    lang.keywords = keywords1
    lang.illegal = .regex("<\\/")
    lang.name = "Julia"
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
    ]

    mode1.scope = .single("number")
    mode1.begin = .regex("(\\b0x[\\d_]*(\\.[\\d_]*)?|0x\\.\\d[\\d_]*)p[-+]?\\d+|\\b0[box][a-fA-F0-9][a-fA-F0-9_]*|(\\b\\d[\\d_]*(\\.[\\d_]*)?|\\.\\d[\\d_]*)([eEfF][-+]?\\d+)?")
    mode1.relevance = 0

    mode2.scope = .single("string")
    mode2.begin = .regex("'(.|\\\\[xXuU][a-zA-Z0-9]+)'")

    mode3.scope = .single("string")
    mode3.contains = [
        .mode(mode4),
        .mode(mode5),
        .mode(mode7),
    ]
    mode3.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\w*\"\"\"")
            mode.end = .regex("\"\"\"\\w*")
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\w*\"")
            mode.end = .regex("\"\\w*")
            return mode
        }(),
    ]

    mode4.begin = .regex("\\\\[\\s\\S]")
    mode4.relevance = 0

    mode5.scope = .single("subst")
    mode5.begin = .regex("\\$\\(")
    mode5.end = .regex("\\)")
    mode5.keywords = keywords1
    mode5.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
    ]

    mode6.scope = .single("string")
    mode6.contains = [
        .mode(mode4),
        .mode(mode5),
        .mode(mode7),
    ]
    mode6.begin = .regex("`")
    mode6.end = .regex("`")

    mode7.scope = .single("variable")
    mode7.begin = .regex("\\$[A-Za-z_\\u00A1-\\uFFFF][A-Za-z_0-9\\u00A1-\\uFFFF]*")

    mode8.scope = .single("meta")
    mode8.begin = .regex("@[A-Za-z_\\u00A1-\\uFFFF][A-Za-z_0-9\\u00A1-\\uFFFF]*")

    mode9.scope = .single("comment")
    mode9.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("#=")
            mode.end = .regex("=#")
            mode.relevance = 10
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#")
            mode.end = .regex("$")
            return mode
        }(),
    ]

    mode10.scope = .single("comment")
    mode10.begin = .regex("#")
    mode10.end = .regex("$")
    mode10.contains = [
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

    mode11.scope = .single("keyword")
    mode11.begin = .regex("\\b(((abstract|primitive)\\s+)type|(mutable\\s+)?struct)\\b")

    mode12.begin = .regex("<:")

    return lang
}

/// Register julia language
public extension HighlightJS {
    func registerJulia() {
        registerLanguage("julia", definition: juliaLanguage)
    }
}
