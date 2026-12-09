// Auto-generated from highlight.js
// Language: powershell

import Foundation

/// powershell language definition
public func powershellLanguage(_ hljs: HighlightJS) -> Language {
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

    lang.name = "PowerShell"
    lang.aliases = ["pwsh", "ps", "ps1"]
    lang.caseInsensitive = true
    lang.keywords = .grouped(["$pattern": "-?[A-z\\.\\-]+\\b" as Any, "keyword": "if else foreach return do while until elseif begin for trap data dynamicparam end break throw param continue finally in switch exit filter try process catch hidden static parameter" as Any, "built_in": "ac asnp cat cd CFS chdir clc clear clhy cli clp cls clv cnsn compare copy cp cpi cpp curl cvpa dbp del diff dir dnsn ebp echo|0 epal epcsv epsn erase etsn exsn fc fhx fl ft fw gal gbp gc gcb gci gcm gcs gdr gerr ghy gi gin gjb gl gm gmo gp gps gpv group gsn gsnp gsv gtz gu gv gwmi h history icm iex ihy ii ipal ipcsv ipmo ipsn irm ise iwmi iwr kill lp ls man md measure mi mount move mp mv nal ndr ni nmo npssc nsn nv ogv oh popd ps pushd pwd r rbp rcjb rcsn rd rdr ren ri rjb rm rmdir rmo rni rnp rp rsn rsnp rujb rv rvpa rwmi sajb sal saps sasv sbp sc scb select set shcm si sl sleep sls sort sp spjb spps spsv start stz sujb sv swmi tee trcm type wget where wjb write" as Any])
    lang.contains = [
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode(mode7),
        .mode(mode10),
        .mode(mode11),
        .mode({
            let mode = Mode()
            mode.scope = .single("class")
            mode.beginKeywords = "class enum"
            mode.end = .regex("\\s*[{]")
            mode.excludeEnd = true
            mode.relevance = 0
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("[a-zA-Z]\\w*")
                    mode.relevance = 0
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.begin = .regex("function\\s+")
            mode.end = .regex("\\s*\\{|$")
            mode.excludeEnd = true
            mode.returnBegin = true
            mode.relevance = 0
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("function")
                    mode.relevance = 0
                    mode.scope = .single("keyword")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("\\w[\\w\\d]*((-)[\\w\\d]+)*")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.scope = .single("params")
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode7),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("using\\s")
            mode.end = .regex("$")
            mode.returnBegin = true
            mode.contains = [
                .mode(mode6),
                .mode(mode8),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("keyword")
                    mode.begin = .regex("(using|assembly|command|module|namespace|type)")
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.scope = .single("operator")
                    mode.begin = .regex("(-and|-as|-band|-bnot|-bor|-bxor|-casesensitive|-ccontains|-ceq|-cge|-cgt|-cle|-clike|-clt|-cmatch|-cne|-cnotcontains|-cnotlike|-cnotmatch|-contains|-creplace|-csplit|-eq|-exact|-f|-file|-ge|-gt|-icontains|-ieq|-ige|-igt|-ile|-ilike|-ilt|-imatch|-in|-ine|-inotcontains|-inotlike|-inotmatch|-ireplace|-is|-isnot|-isplit|-join|-le|-like|-lt|-match|-ne|-not|-notcontains|-notin|-notlike|-notmatch|-or|-regex|-replace|-shl|-shr|-split|-wildcard|-xor)\\b")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.scope = .single("literal")
                    mode.begin = .regex("(-){1,2}[\\w\\d-]+")
                    mode.relevance = 0
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode(mode2),
    ]

    mode1.scope = .single("function")
    mode1.begin = .regex("\\[.*\\]\\s*[\\w]+[ ]??\\(")
    mode1.end = .regex("$")
    mode1.returnBegin = true
    mode1.relevance = 0
    mode1.contains = [
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.begin = .regex("(if|else|foreach|return|do|while|until|elseif|begin|for|trap|data|dynamicparam|end|break|throw|param|continue|finally|in|switch|exit|filter|try|process|catch|hidden|static|parameter)\\b")
            mode.endsParent = true
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("title")
            mode.begin = .regex("[a-zA-Z]\\w*")
            mode.relevance = 0
            mode.endsParent = true
            return mode
        }()),
    ]

    mode2.begin = .regex("\\[")
    mode2.end = .regex("\\]")
    mode2.excludeBegin = true
    mode2.excludeEnd = true
    mode2.relevance = 0
    mode2.contains = [
        .selfReference,
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode5),
        .mode(mode6),
        .mode(mode8),
        .mode(mode9),
        .mode(mode7),
        .mode(mode10),
        .mode(mode11),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(string|char|byte|int|long|bool|decimal|single|double|DateTime|xml|array|hashtable|void)")
            mode.scope = .single("built_in")
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("type")
            mode.begin = .regex("[\\.\\w\\d]+")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode3.scope = .single("comment")
    mode3.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("doctag")
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("\\.(synopsis|description|example|inputs|outputs|notes|link|component|role|functionality)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\.(parameter|forwardhelptargetname|forwardhelpcategory|remotehelprunspace|externalhelp)\\s+\\S+")
                    return mode
                }(),
            ]
            return mode
        }()),
    ]
    mode3.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("#")
            mode.end = .regex("$")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("<#")
            mode.end = .regex("#>")
            return mode
        }(),
    ]

    mode4.begin = .regex("`[\\s\\S]")
    mode4.relevance = 0

    mode5.scope = .single("number")
    mode5.begin = .regex("\\b\\d+(\\.\\d+)?")
    mode5.relevance = 0

    mode6.scope = .single("string")
    mode6.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("@\"")
            mode.end = .regex("^\"@")
            return mode
        }(),
    ]
    mode6.contains = [
        .mode(mode4),
        .mode(mode7),
        .mode({
            let mode = Mode()
            mode.scope = .single("variable")
            mode.begin = .regex("\\$[A-z]")
            mode.end = .regex("[^A-z]")
            return mode
        }()),
    ]

    mode7.scope = .single("variable")
    mode7.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\$\\B")
            return mode
        }(),
        {
            let mode = Mode()
            mode.scope = .single("keyword")
            mode.begin = .regex("\\$this")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\$[\\w\\d][\\w\\d_:]*")
            return mode
        }(),
    ]

    mode8.scope = .single("string")
    mode8.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("@'")
            mode.end = .regex("^'@")
            return mode
        }(),
    ]

    mode9.scope = .single("built_in")
    mode9.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("(Add|Clear|Close|Copy|Enter|Exit|Find|Format|Get|Hide|Join|Lock|Move|New|Open|Optimize|Pop|Push|Redo|Remove|Rename|Reset|Resize|Search|Select|Set|Show|Skip|Split|Step|Switch|Undo|Unlock|Watch|Backup|Checkpoint|Compare|Compress|Convert|ConvertFrom|ConvertTo|Dismount|Edit|Expand|Export|Group|Import|Initialize|Limit|Merge|Mount|Out|Publish|Restore|Save|Sync|Unpublish|Update|Approve|Assert|Build|Complete|Confirm|Deny|Deploy|Disable|Enable|Install|Invoke|Register|Request|Restart|Resume|Start|Stop|Submit|Suspend|Uninstall|Unregister|Wait|Debug|Measure|Ping|Repair|Resolve|Test|Trace|Connect|Disconnect|Read|Receive|Send|Write|Block|Grant|Protect|Revoke|Unblock|Unprotect|Use|ForEach|Sort|Tee|Where)+(-)[\\w\\d]+")
            return mode
        }(),
    ]

    mode10.scope = .single("literal")
    mode10.begin = .regex("\\$(null|true|false)\\b")

    mode11.scope = .single("selector-tag")
    mode11.begin = .regex("@\\B")
    mode11.relevance = 0

    return lang
}

/// Register powershell language
public extension HighlightJS {
    func registerPowershell() {
        registerLanguage("powershell", definition: powershellLanguage)
    }
}
