// Auto-generated from highlight.js
// Language: llvm

import Foundation

/// llvm language definition
public func llvmLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()

    lang.name = "LLVM IR"
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "begin end true false declare define global constant private linker_private internal available_externally linkonce linkonce_odr weak weak_odr appending dllimport dllexport common default hidden protected extern_weak external thread_local zeroinitializer undef null to tail target triple datalayout volatile nuw nsw nnan ninf nsz arcp fast exact inbounds align addrspace section alias module asm sideeffect gc dbg linker_private_weak attributes blockaddress initialexec localdynamic localexec prefix unnamed_addr ccc fastcc coldcc x86_stdcallcc x86_fastcallcc arm_apcscc arm_aapcscc arm_aapcs_vfpcc ptx_device ptx_kernel intel_ocl_bicc msp430_intrcc spir_func spir_kernel x86_64_sysvcc x86_64_win64cc x86_thiscallcc cc c signext zeroext inreg sret nounwind noreturn noalias nocapture byval nest readnone readonly inlinehint noinline alwaysinline optsize ssp sspreq noredzone noimplicitfloat naked builtin cold nobuiltin noduplicate nonlazybind optnone returns_twice sanitize_address sanitize_memory sanitize_thread sspstrong uwtable returned type eq ne slt sgt sle sge ult ugt ule uge oeq one olt ogt ole oge ord uno ueq une x acq_rel acquire alignstack atomic catch cleanup filter inteldialect max min monotonic nand personality release seq_cst singlethread umax umin unordered xchg add fadd sub fsub mul fmul udiv sdiv fdiv urem srem frem shl lshr ashr and or xor icmp fcmp phi call trunc zext sext fptrunc fpext uitofp sitofp fptoui fptosi inttoptr ptrtoint bitcast addrspacecast select va_arg ret br switch invoke unwind unreachable indirectbr landingpad resume malloc alloca free load store getelementptr extractelement insertelement shufflevector getresult extractvalue insertvalue atomicrmw cmpxchg fence argmemonly" as Any, "type": "void half bfloat float double fp128 x86_fp80 ppc_fp128 x86_amx x86_mmx ptr label token metadata opaque" as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("type")
            mode.begin = .regex("\\bi\\d+(?=\\s|\\b)")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex(";\\s*$")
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
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("/\\*")
            mode.end = .regex("\\*/")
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
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("char.escape")
                    mode.match = .regex("\\\\\\d\\d")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("@([-a-zA-Z$._][\\w$.-]*)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("@\\d+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("!([-a-zA-Z$._][\\w$.-]*)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("!\\d+([-a-zA-Z$._][\\w$.-]*)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("!\\d+")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("punctuation")
            mode.relevance = 0
            mode.begin = .regex(",")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("operator")
            mode.relevance = 0
            mode.begin = .regex("=")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("%([-a-zA-Z$._][\\w$.-]*)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("%\\d+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("#\\d+")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("^[ \\t]*[a-z]+:")
                    return mode
                }(),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("[su]?0[xX][KMLHR]?[a-fA-F0-9]+")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("[-+]?\\d+(?:[.]\\d+)?(?:[eE][-+]?\\d+(?:[.]\\d+)?)?")
                    return mode
                }(),
            ]
            mode.relevance = 0
            return mode
        }()),
    ]

    return lang
}

/// Register llvm language
public extension HighlightJS {
    func registerLlvm() {
        registerLanguage("llvm", definition: llvmLanguage)
    }
}
