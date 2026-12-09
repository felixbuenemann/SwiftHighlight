// Auto-generated from highlight.js
// Language: clojure

import Foundation

/// clojure language definition
public func clojureLanguage(_ hljs: HighlightJS) -> Language {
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

    lang.name = "Clojure"
    lang.aliases = ["clj", "edn"]
    lang.illegal = .regex("\\S")
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
    ]

    mode1.scope = .single("punctuation")
    mode1.match = .regex(",")
    mode1.relevance = 0

    mode2.begin = .regex("\\(")
    mode2.end = .regex("\\)")
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.beginKeywords = "def defonce defprotocol defstruct defmulti defmethod defn- defn defmacro deftype defrecord"
            mode.keywords = .grouped(["$pattern": "[#]?[a-zA-Z_\\-!.?+*=<>&'][a-zA-Z_\\-!.?+*=<>&'0-9/;:$#]*" as Any, "keyword": "def defonce defprotocol defstruct defmulti defmethod defn- defn defmacro deftype defrecord" as Any])
            mode.end = .regex("(\\[|#|\\d|\"|:|\\{|\\)|\\(|$)")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[#]?[a-zA-Z_\\-!.?+*=<>&'][a-zA-Z_\\-!.?+*=<>&'0-9/;:$#]*")
                    mode.relevance = 0
                    mode.excludeEnd = true
                    mode.endsParent = true
                    return mode
                }()),
                .mode(mode1),
                .mode(mode2),
                .mode(mode3),
                .mode(mode4),
                .mode(mode6),
                .mode(mode7),
                .mode(mode8),
                .mode(mode9),
                .mode(mode10),
                .mode(mode11),
                .mode(mode12),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.keywords = .grouped(["$pattern": "[#]?[a-zA-Z_\\-!.?+*=<>&'][a-zA-Z_\\-!.?+*=<>&'0-9/;:$#]*" as Any, "built_in": "def defonce defprotocol defstruct defmulti defmethod defn- defn defmacro deftype defrecord cond apply if-not if-let if not not= =|0 <|0 >|0 <=|0 >=|0 ==|0 +|0 /|0 *|0 -|0 rem quot neg? pos? delay? symbol? keyword? true? false? integer? empty? coll? list? set? ifn? fn? associative? sequential? sorted? counted? reversible? number? decimal? class? distinct? isa? float? rational? reduced? ratio? odd? even? char? seq? vector? string? map? nil? contains? zero? instance? not-every? not-any? libspec? -> ->> .. . inc compare do dotimes mapcat take remove take-while drop letfn drop-last take-last drop-while while intern condp case reduced cycle split-at split-with repeat replicate iterate range merge zipmap declare line-seq sort comparator sort-by dorun doall nthnext nthrest partition eval doseq await await-for let agent atom send send-off release-pending-sends add-watch mapv filterv remove-watch agent-error restart-agent set-error-handler error-handler set-error-mode! error-mode shutdown-agents quote var fn loop recur throw try monitor-enter monitor-exit macroexpand macroexpand-1 for dosync and or when when-not when-let comp juxt partial sequence memoize constantly complement identity assert peek pop doto proxy first rest cons cast coll last butlast sigs reify second ffirst fnext nfirst nnext meta with-meta ns in-ns create-ns import refer keys select-keys vals key val rseq name namespace promise into transient persistent! conj! assoc! dissoc! pop! disj! use class type num float double short byte boolean bigint biginteger bigdec print-method print-dup throw-if printf format load compile get-in update-in pr pr-on newline flush read slurp read-line subvec with-open memfn time re-find re-groups rand-int rand mod locking assert-valid-fdecl alias resolve ref deref refset swap! reset! set-validator! compare-and-set! alter-meta! reset-meta! commute get-validator alter ref-set ref-history-count ref-min-history ref-max-history ensure sync io! new next conj set! to-array future future-call into-array aset gen-class reduce map filter find empty hash-map hash-set sorted-map sorted-map-by sorted-set sorted-set-by vec vector seq flatten reverse assoc dissoc list disj get union difference intersection extend extend-type extend-protocol int nth delay count concat chunk chunk-buffer chunk-append chunk-first chunk-rest max min dec unchecked-inc-int unchecked-inc unchecked-dec-inc unchecked-dec unchecked-negate unchecked-add-int unchecked-add unchecked-subtract-int unchecked-subtract chunk-next chunk-cons chunked-seq? prn vary-meta lazy-seq spread list* str find-keyword keyword symbol gensym force rationalize" as Any])
            mode.scope = .single("name")
            mode.begin = .regex("[#]?[a-zA-Z_\\-!.?+*=<>&'][a-zA-Z_\\-!.?+*=<>&'0-9/;:$#]*")
            mode.relevance = 0
            mode.starts = mode13
            return mode
        }()),
        .mode(mode13),
    ]

    mode3.scope = .single("character")
    mode3.variants = [
        {
            let mode = Mode()
            mode.match = .regex("\\\\o[0-3]?[0-7]{1,2}")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\\\u[0-9a-fA-F]{4}")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\\\(newline|space|tab|formfeed|backspace|return)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("\\\\\\S")
            mode.relevance = 0
            return mode
        }(),
    ]

    mode4.scope = .single("regex")
    mode4.begin = .regex("#\"")
    mode4.end = .regex("\"")
    mode4.contains = [
        .mode(mode5),
    ]

    mode5.begin = .regex("\\\\[\\s\\S]")
    mode5.relevance = 0

    mode6.scope = .single("string")
    mode6.begin = .regex("\"")
    mode6.end = .regex("\"")
    mode6.contains = [
        .mode(mode5),
    ]

    mode7.scope = .single("comment")
    mode7.begin = .regex(";")
    mode7.end = .regex("$")
    mode7.contains = [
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
    mode7.relevance = 0

    mode8.scope = .single("symbol")
    mode8.begin = .regex("[\\:]{1,2}[#]?[a-zA-Z_\\-!.?+*=<>&'][a-zA-Z_\\-!.?+*=<>&'0-9/;:$#]*")

    mode9.begin = .regex("\\[|(#::?[#]?[a-zA-Z_\\-!.?+*=<>&'][a-zA-Z_\\-!.?+*=<>&'0-9/;:$#]*)?\\{")
    mode9.end = .regex("[\\]\\}]")
    mode9.relevance = 0
    mode9.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .selfReference,
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
    ]

    mode10.scope = .single("number")
    mode10.relevance = 0
    mode10.variants = [
        {
            let mode = Mode()
            mode.match = .regex("[-+]?0[xX][0-9a-fA-F]+N?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("[-+]?0[0-7]+N?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("[-+]?[1-9][0-9]?[rR][0-9a-zA-Z]+N?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("[-+]?[0-9]+\\/[0-9]+N?")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("[-+]?[0-9]+((\\.[0-9]*([eE][+-]?[0-9]+)?M?)|([eE][+-]?[0-9]+M?|M))")
            return mode
        }(),
        {
            let mode = Mode()
            mode.match = .regex("[-+]?([1-9][0-9]*|0)N?")
            return mode
        }(),
    ]

    mode11.scope = .single("literal")
    mode11.begin = .regex("\\b(true|false|nil)\\b")

    mode12.begin = .regex("[#]?[a-zA-Z_\\-!.?+*=<>&'][a-zA-Z_\\-!.?+*=<>&'0-9/;:$#]*")
    mode12.relevance = 0

    mode13.endsWithParent = true
    mode13.relevance = 0
    mode13.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode(mode4),
        .mode(mode6),
        .mode(mode7),
        .mode(mode8),
        .mode(mode9),
        .mode(mode10),
        .mode(mode11),
        .mode(mode12),
    ]

    return lang
}

/// Register clojure language
public extension HighlightJS {
    func registerClojure() {
        registerLanguage("clojure", definition: clojureLanguage)
    }
}
