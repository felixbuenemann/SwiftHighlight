// Auto-generated from highlight.js
// Language: latex

import Foundation

/// latex language definition
public func latexLanguage(_ hljs: HighlightJS) -> Language {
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
    let mode15 = Mode()
    let mode16 = Mode()

    lang.name = "LaTeX"
    lang.aliases = ["tex"]
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\verb(?![a-zA-Z@:_])")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\verb" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.scope = .single("string")
                        mode.begin = .regex("(.|\\r?\\n)")
                        mode.end = .regex("(.|\\r?\\n)")
                        mode.excludeBegin = true
                        mode.excludeEnd = true
                        mode.endsParent = true
                        mode.onBegin = GrammarCallbacks.captureDelimiter
                        mode.onEnd = GrammarCallbacks.matchDelimiter
                        return mode
                    }()),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\lstinline(?![a-zA-Z@:_])")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\lstinline" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.scope = .single("string")
                        mode.begin = .regex("(.|\\r?\\n)")
                        mode.end = .regex("(.|\\r?\\n)")
                        mode.excludeBegin = true
                        mode.excludeEnd = true
                        mode.endsParent = true
                        mode.onBegin = GrammarCallbacks.captureDelimiter
                        mode.onEnd = GrammarCallbacks.matchDelimiter
                        return mode
                    }()),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\mint(?![a-zA-Z@:_])")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\mint" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode(mode1),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode2),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.contains = [
                            .mode({
                                let mode = Mode()
                                mode.scope = .single("string")
                                mode.begin = .regex("(.|\\r?\\n)")
                                mode.end = .regex("(.|\\r?\\n)")
                                mode.excludeBegin = true
                                mode.excludeEnd = true
                                mode.endsParent = true
                                mode.onBegin = GrammarCallbacks.captureDelimiter
                                mode.onEnd = GrammarCallbacks.matchDelimiter
                                return mode
                            }()),
                        ]
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\mintinline(?![a-zA-Z@:_])")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\mintinline" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode(mode1),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode2),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.contains = [
                            .mode({
                                let mode = Mode()
                                mode.relevance = 0
                                mode.begin = .regex("\\{")
                                mode.starts = {
                                    let mode = Mode()
                                    mode.endsParent = true
                                    mode.contains = [
                                        .mode({
                                            let mode = Mode()
                                            mode.scope = .single("string")
                                            mode.end = .regex("(?=\\})")
                                            mode.endsParent = true
                                            mode.contains = [
                                                .mode({
                                                    let mode = Mode()
                                                    mode.begin = .regex("\\{")
                                                    mode.end = .regex("\\}")
                                                    mode.relevance = 0
                                                    mode.contains = [
                                                        .selfReference,
                                                    ]
                                                    return mode
                                                }()),
                                            ]
                                            return mode
                                        }()),
                                    ]
                                    return mode
                                }()
                                return mode
                            }()),
                            .mode({
                                let mode = Mode()
                                mode.scope = .single("string")
                                mode.begin = .regex("(.|\\r?\\n)")
                                mode.end = .regex("(.|\\r?\\n)")
                                mode.excludeBegin = true
                                mode.excludeEnd = true
                                mode.endsParent = true
                                mode.onBegin = GrammarCallbacks.captureDelimiter
                                mode.onEnd = GrammarCallbacks.matchDelimiter
                                return mode
                            }()),
                        ]
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\url(?![a-zA-Z@:_])")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\url" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.relevance = 0
                        mode.begin = .regex("\\{")
                        mode.starts = {
                            let mode = Mode()
                            mode.endsParent = true
                            mode.contains = [
                                .mode({
                                    let mode = Mode()
                                    mode.scope = .single("link")
                                    mode.end = .regex("(?=\\})")
                                    mode.endsParent = true
                                    mode.contains = [
                                        .mode({
                                            let mode = Mode()
                                            mode.begin = .regex("\\{")
                                            mode.end = .regex("\\}")
                                            mode.relevance = 0
                                            mode.contains = [
                                                .selfReference,
                                            ]
                                            return mode
                                        }()),
                                    ]
                                    return mode
                                }()),
                            ]
                            return mode
                        }()
                        return mode
                    }()),
                    .mode({
                        let mode = Mode()
                        mode.relevance = 0
                        mode.begin = .regex("\\{")
                        mode.starts = {
                            let mode = Mode()
                            mode.endsParent = true
                            mode.contains = [
                                .mode({
                                    let mode = Mode()
                                    mode.scope = .single("link")
                                    mode.end = .regex("(?=\\})")
                                    mode.endsParent = true
                                    mode.contains = [
                                        .mode({
                                            let mode = Mode()
                                            mode.begin = .regex("\\{")
                                            mode.end = .regex("\\}")
                                            mode.relevance = 0
                                            mode.contains = [
                                                .selfReference,
                                            ]
                                            return mode
                                        }()),
                                    ]
                                    return mode
                                }()),
                            ]
                            return mode
                        }()
                        return mode
                    }()),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\hyperref(?![a-zA-Z@:_])")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\hyperref" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode({
                        let mode = Mode()
                        mode.relevance = 0
                        mode.begin = .regex("\\{")
                        mode.starts = {
                            let mode = Mode()
                            mode.endsParent = true
                            mode.contains = [
                                .mode({
                                    let mode = Mode()
                                    mode.scope = .single("link")
                                    mode.end = .regex("(?=\\})")
                                    mode.endsParent = true
                                    mode.contains = [
                                        .mode({
                                            let mode = Mode()
                                            mode.begin = .regex("\\{")
                                            mode.end = .regex("\\}")
                                            mode.relevance = 0
                                            mode.contains = [
                                                .selfReference,
                                            ]
                                            return mode
                                        }()),
                                    ]
                                    return mode
                                }()),
                            ]
                            return mode
                        }()
                        return mode
                    }()),
                ]
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\href(?![a-zA-Z@:_])")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\href" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.contains = [
                    .mode(mode1),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode16),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.contains = [
                            .mode({
                                let mode = Mode()
                                mode.relevance = 0
                                mode.begin = .regex("\\{")
                                mode.starts = {
                                    let mode = Mode()
                                    mode.endsParent = true
                                    mode.contains = [
                                        .mode({
                                            let mode = Mode()
                                            mode.scope = .single("link")
                                            mode.end = .regex("(?=\\})")
                                            mode.endsParent = true
                                            mode.contains = [
                                                .mode({
                                                    let mode = Mode()
                                                    mode.begin = .regex("\\{")
                                                    mode.end = .regex("\\}")
                                                    mode.relevance = 0
                                                    mode.contains = [
                                                        .selfReference,
                                                    ]
                                                    return mode
                                                }()),
                                            ]
                                            return mode
                                        }()),
                                    ]
                                    return mode
                                }()
                                return mode
                            }()),
                        ]
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{verbatim\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.end = .regex("(?=\\\\end\\{verbatim\\})")
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{filecontents\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode2),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.end = .regex("(?=\\\\end\\{filecontents\\})")
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{Verbatim\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode16),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.end = .regex("(?=\\\\end\\{Verbatim\\})")
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{BVerbatim\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode16),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.end = .regex("(?=\\\\end\\{BVerbatim\\})")
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{LVerbatim\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode16),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.end = .regex("(?=\\\\end\\{LVerbatim\\})")
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{verbatim\\*\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.scope = .single("string")
                    mode.end = .regex("(?=\\\\end\\{verbatim\\*\\})")
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{filecontents\\*\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode2),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.end = .regex("(?=\\\\end\\{filecontents\\*\\})")
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{Verbatim\\*\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode16),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.end = .regex("(?=\\\\end\\{Verbatim\\*\\})")
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{BVerbatim\\*\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode16),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.end = .regex("(?=\\\\end\\{BVerbatim\\*\\})")
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{LVerbatim\\*\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode16),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.scope = .single("string")
                            mode.end = .regex("(?=\\\\end\\{LVerbatim\\*\\})")
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\begin(?=[ \t]*(\\r?\\n[ \t]*)?\\{minted\\})")
            mode.keywords = .grouped(["$pattern": "\\\\[a-zA-Z]+" as Any, "keyword": "\\begin" as Any])
            mode.relevance = 0
            mode.contains = [
                .mode(mode1),
            ]
            mode.starts = {
                let mode = Mode()
                mode.relevance = 0
                mode.contains = [
                    .mode(mode2),
                ]
                mode.starts = {
                    let mode = Mode()
                    mode.contains = [
                        .mode(mode1),
                    ]
                    mode.starts = {
                        let mode = Mode()
                        mode.relevance = 0
                        mode.contains = [
                            .mode(mode16),
                        ]
                        mode.starts = {
                            let mode = Mode()
                            mode.contains = [
                                .mode(mode1),
                            ]
                            mode.starts = {
                                let mode = Mode()
                                mode.relevance = 0
                                mode.contains = [
                                    .mode(mode2),
                                ]
                                mode.starts = {
                                    let mode = Mode()
                                    mode.scope = .single("string")
                                    mode.end = .regex("(?=\\\\end\\{minted\\})")
                                    return mode
                                }()
                                return mode
                            }()
                            return mode
                        }()
                        return mode
                    }()
                    return mode
                }()
                return mode
            }()
            return mode
        }()),
        .mode(mode4),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
    ]

    mode1.begin = .regex("\\s+")
    mode1.relevance = 0

    mode2.begin = .regex("\\{")
    mode2.end = .regex("\\}")
    mode2.relevance = 0
    mode2.contains = [
        .mode(mode3),
        .mode(mode4),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
    ]
    mode2.endsParent = true

    mode3.begin = .regex("\\{")
    mode3.end = .regex("\\}")
    mode3.relevance = 0
    mode3.contains = [
        .selfReference,
        .mode(mode4),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
    ]

    mode4.scope = .single("keyword")
    mode4.begin = .regex("\\\\")
    mode4.relevance = 0
    mode4.contains = [
        .mode({
            let mode = Mode()
            mode.endsParent = true
            mode.begin = .regex("(?:(?:NeedsTeXFormat|RequirePackage|GetIdInfo)(?![a-zA-Z@:_])|Provides(?:Expl)?(?:Package|Class|File)(?![a-zA-Z@:_])|(?:DeclareOption|ProcessOptions)(?![a-zA-Z@:_])|(?:documentclass|usepackage|input|include)(?![a-zA-Z@:_])|makeat(?:letter|other)(?![a-zA-Z@:_])|ExplSyntax(?:On|Off)(?![a-zA-Z@:_])|(?:new|renew|provide)?command(?![a-zA-Z@:_])|(?:re)newenvironment(?![a-zA-Z@:_])|(?:New|Renew|Provide|Declare)(?:Expandable)?DocumentCommand(?![a-zA-Z@:_])|(?:New|Renew|Provide|Declare)DocumentEnvironment(?![a-zA-Z@:_])|(?:(?:e|g|x)?def|let)(?![a-zA-Z@:_])|(?:begin|end)(?![a-zA-Z@:_])|(?:part|chapter|(?:sub){0,2}section|(?:sub)?paragraph)(?![a-zA-Z@:_])|caption(?![a-zA-Z@:_])|(?:label|(?:eq|page|name)?ref|(?:paren|foot|super)?cite)(?![a-zA-Z@:_])|(?:alpha|beta|[Gg]amma|[Dd]elta|(?:var)?epsilon|zeta|eta|[Tt]heta|vartheta)(?![a-zA-Z@:_])|(?:iota|(?:var)?kappa|[Ll]ambda|mu|nu|[Xx]i|[Pp]i|varpi|(?:var)rho)(?![a-zA-Z@:_])|(?:[Ss]igma|varsigma|tau|[Uu]psilon|[Pp]hi|varphi|chi|[Pp]si|[Oo]mega)(?![a-zA-Z@:_])|(?:frac|sum|prod|lim|infty|times|sqrt|leq|geq|left|right|middle|[bB]igg?)(?![a-zA-Z@:_])|(?:[lr]angle|q?quad|[lcvdi]?dots|d?dot|hat|tilde|bar)(?![a-zA-Z@:_]))")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.endsParent = true
            mode.begin = .regex("(?:__)?[a-zA-Z]{2,}_[a-zA-Z](?:_?[a-zA-Z])+:[a-zA-Z]*(?![a-zA-Z:_])|[lgc]__?[a-zA-Z](?:_?[a-zA-Z])*_[a-zA-Z]{2,}(?![a-zA-Z:_])|[qs]__?[a-zA-Z](?:_?[a-zA-Z])+(?![a-zA-Z:_])|use(?:_i)?:[a-zA-Z]*(?![a-zA-Z:_])|(?:else|fi|or):(?![a-zA-Z:_])|(?:if|cs|exp):w(?![a-zA-Z:_])|(?:hbox|vbox):n(?![a-zA-Z:_])|::[a-zA-Z]_unbraced(?![a-zA-Z:_])|::[a-zA-Z:](?![a-zA-Z:_])")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.endsParent = true
            mode.variants = [
                mode5,
                mode6,
                mode7,
                mode8,
                mode9,
                mode10,
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.endsParent = true
            mode.relevance = 0
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("[a-zA-Z@]+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("[^a-zA-Z@]?")
                    return mode
                }(),
            ]
            return mode
        }()),
    ]

    mode5.begin = .regex("\\^{6}[0-9a-f]{6}")

    mode6.begin = .regex("\\^{5}[0-9a-f]{5}")

    mode7.begin = .regex("\\^{4}[0-9a-f]{4}")

    mode8.begin = .regex("\\^{3}[0-9a-f]{3}")

    mode9.begin = .regex("\\^{2}[0-9a-f]{2}")

    mode10.begin = .regex("\\^{2}[\\u0000-\\u007f]")

    mode11.scope = .single("params")
    mode11.relevance = 0
    mode11.begin = .regex("#+\\d?")

    mode12.variants = [
        mode5,
        mode6,
        mode7,
        mode8,
        mode9,
        mode10,
    ]

    mode13.scope = .single("built_in")
    mode13.relevance = 0
    mode13.begin = .regex("[$&^_]")

    mode14.scope = .single("meta")
    mode14.begin = .regex("% ?!(T[eE]X|tex|BIB|bib)")
    mode14.end = .regex("$")
    mode14.relevance = 10

    mode15.scope = .single("comment")
    mode15.begin = .regex("%")
    mode15.end = .regex("$")
    mode15.contains = [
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
    mode15.relevance = 0

    mode16.begin = .regex("\\[")
    mode16.end = .regex("\\]")
    mode16.endsParent = true
    mode16.relevance = 0
    mode16.contains = [
        .mode(mode3),
        .mode(mode4),
        .mode(mode11),
        .mode(mode12),
        .mode(mode13),
        .mode(mode14),
        .mode(mode15),
    ]

    return lang
}

/// Register latex language
public extension HighlightJS {
    func registerLatex() {
        registerLanguage("latex", definition: latexLanguage)
    }
}
