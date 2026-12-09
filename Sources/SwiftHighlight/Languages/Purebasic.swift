// Auto-generated from highlight.js
// Language: purebasic

import Foundation

/// purebasic language definition
public func purebasicLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "PureBASIC"
    lang.aliases = ["pb", "pbi"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "Align And Array As Break CallDebugger Case CompilerCase CompilerDefault CompilerElse CompilerElseIf CompilerEndIf CompilerEndSelect CompilerError CompilerIf CompilerSelect CompilerWarning Continue Data DataSection Debug DebugLevel Declare DeclareC DeclareCDLL DeclareDLL DeclareModule Default Define Dim DisableASM DisableDebugger DisableExplicit Else ElseIf EnableASM EnableDebugger EnableExplicit End EndDataSection EndDeclareModule EndEnumeration EndIf EndImport EndInterface EndMacro EndModule EndProcedure EndSelect EndStructure EndStructureUnion EndWith Enumeration EnumerationBinary Extends FakeReturn For ForEach ForEver Global Gosub Goto If Import ImportC IncludeBinary IncludeFile IncludePath Interface List Macro MacroExpandedCount Map Module NewList NewMap Next Not Or Procedure ProcedureC ProcedureCDLL ProcedureDLL ProcedureReturn Protected Prototype PrototypeC ReDim Read Repeat Restore Return Runtime Select Shared Static Step Structure StructureUnion Swap Threaded To UndefineMacro Until UnuseModule UseModule Wend While With XIncludeFile XOr" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex(";")
            mode.end = .regex("$")
            mode.contains = [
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
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.begin = .regex("\\b(Procedure|Declare)(C|CDLL|DLL)?\\b")
            mode.end = .regex("\\(")
            mode.excludeEnd = true
            mode.returnBegin = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("keyword")
                    mode.begin = .regex("(Procedure|Declare)(C|CDLL|DLL)?")
                    mode.excludeEnd = true
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("type")
                    mode.begin = .regex("\\.\\w*")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-zA-Z_]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("(~)?\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("#[a-zA-Z_]\\w*\\$?")
            return mode
        }()),
    ]

    return lang
}

/// Register purebasic language
public extension HighlightJS {
    func registerPurebasic() {
        registerLanguage("purebasic", definition: purebasicLanguage)
    }
}
