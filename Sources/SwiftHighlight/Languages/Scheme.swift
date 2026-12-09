// Auto-generated from highlight.js
// Language: scheme

import Foundation

/// scheme language definition
public func schemeLanguage(_ hljs: HighlightJS) -> Language {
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

    lang.name = "Scheme"
    lang.aliases = ["scm"]
    lang.illegal = .regex("\\S")
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("meta")
            mode.begin = .regex("^#![ ]*\\/")
            mode.end = .regex("$")
            mode.relevance = 0
            mode.onBegin = GrammarCallbacks.shebang
            return mode
        }()),
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode7),
        .mode(mode9),
        .mode(mode10),
    ]

    mode1.scope = .single("number")
    mode1.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("(-|\\+)?\\d+([./]\\d+)?")
            mode.relevance = 0
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(-|\\+)?\\d+([./]\\d+)?[+\\-](-|\\+)?\\d+([./]\\d+)?i")
            mode.relevance = 0
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#b[0-1]+(/[0-1]+)?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#o[0-7]+(/[0-7]+)?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#x[0-9a-f]+(/[0-9a-f]+)?")
            return mode
        }(),
    ]

    mode2.scope = .single("string")
    mode2.begin = .regex("\"")
    mode2.end = .regex("\"")
    mode2.illegal = .regex("\\n")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode3.scope = .single("symbol")
    mode3.begin = .regex("'[^\\(\\)\\[\\]\\{\\}\",'`;#|\\\\\\s]+")

    mode4.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("`")
            return mode
        }(),
    ]
    mode4.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            mode.contains = [
                .selfReference,
                .mode(mode5),
                .mode(mode2),
                .mode(mode1),
                .mode(mode6),
                .mode(mode3),
            ]
            return mode
        }()),
    ]

    mode5.scope = .single("literal")
    mode5.begin = .regex("(#t|#f|#\\\\[^\\(\\)\\[\\]\\{\\}\",'`;#|\\\\\\s]+|#\\\\.)")

    mode6.begin = .regex("[^\\(\\)\\[\\]\\{\\}\",'`;#|\\\\\\s]+")
    mode6.relevance = 0

    mode7.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\(")
            mode.end = .regex("\\)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\[")
            mode.end = .regex("\\]")
            return mode
        }(),
    ]
    mode7.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("lambda")
            mode.endsWithParent = true
            mode.returnBegin = true
            mode.contains = [
                .mode(mode8),
                .mode({
                    let mode = Mode()
                    mode.endsParent = true
                    mode.variants = [
                        {
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            return mode
                        }(),
                        {
                            let mode = Mode()
                            mode.begin = .regex("\\[")
                            mode.end = .regex("\\]")
                            return mode
                        }(),
                    ]
                    mode.contains = [
                        .mode(mode6),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode(mode8),
        .mode({
            let mode = Mode()
            mode.endsWithParent = true
            mode.relevance = 0
            mode.contains = [
                .mode(mode5),
                .mode(mode1),
                .mode(mode2),
                .mode(mode6),
                .mode(mode3),
                .mode(mode4),
                .mode(mode7),
                .mode(mode9),
                .mode(mode10),
            ]
            return mode
        }()),
    ]

    mode8.scope = .single("name")
    mode8.relevance = 0
    mode8.begin = .regex("[^\\(\\)\\[\\]\\{\\}\",'`;#|\\\\\\s]+")
    mode8.keywords = .grouped(["$pattern": "[^\\(\\)\\[\\]\\{\\}\",'`;#|\\\\\\s]+" as Any, "built_in": "case-lambda call/cc class define-class exit-handler field import inherit init-field interface let*-values let-values let/ec mixin opt-lambda override protect provide public rename require require-for-syntax syntax syntax-case syntax-error unit/sig unless when with-syntax and begin call-with-current-continuation call-with-input-file call-with-output-file case cond define define-syntax delay do dynamic-wind else for-each if lambda let let* let-syntax letrec letrec-syntax map or syntax-rules ' * + , ,@ - ... / ; < <= = => > >= ` abs acos angle append apply asin assoc assq assv atan boolean? caar cadr call-with-values car cdddar cddddr cdr ceiling char->integer char-alphabetic? char-ci<=? char-ci<? char-ci=? char-ci>=? char-ci>? char-downcase char-lower-case? char-numeric? char-ready? char-upcase char-upper-case? char-whitespace? char<=? char<? char=? char>=? char>? char? close-input-port close-output-port complex? cons cos current-input-port current-output-port denominator display eof-object? eq? equal? eqv? eval even? exact->inexact exact? exp expt floor force gcd imag-part inexact->exact inexact? input-port? integer->char integer? interaction-environment lcm length list list->string list->vector list-ref list-tail list? load log magnitude make-polar make-rectangular make-string make-vector max member memq memv min modulo negative? newline not null-environment null? number->string number? numerator odd? open-input-file open-output-file output-port? pair? peek-char port? positive? procedure? quasiquote quote quotient rational? rationalize read read-char real-part real? remainder reverse round scheme-report-environment set! set-car! set-cdr! sin sqrt string string->list string->number string->symbol string-append string-ci<=? string-ci<? string-ci=? string-ci>=? string-ci>? string-copy string-fill! string-length string-ref string-set! string<=? string<? string=? string>=? string>? string? substring symbol->string symbol? tan transcript-off transcript-on truncate values vector vector->list vector-fill! vector-length vector-ref vector-set! with-input-from-file with-output-to-file write write-char zero?" as Any])

    mode9.scope = .single("comment")
    mode9.begin = .regex(";")
    mode9.end = .regex("$")
    mode9.contains = [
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
    mode9.relevance = 0

    mode10.scope = .single("comment")
    mode10.begin = .regex("#\\|")
    mode10.end = .regex("\\|#")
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

    return lang
}

/// Register scheme language
public extension HighlightJS {
    func registerScheme() {
        registerLanguage("scheme", definition: schemeLanguage)
    }
}
