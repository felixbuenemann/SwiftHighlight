// Auto-generated from highlight.js
// Language: arduino

import Foundation

/// arduino language definition
public func arduinoLanguage(_ hljs: HighlightJS) -> Language {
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
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "type": ["bool", "char", "char16_t", "char32_t", "char8_t", "double", "float", "int", "long", "short", "void", "wchar_t", "unsigned", "signed", "const", "static", "boolean", "byte", "word", "String"] as Any, "keyword": ["alignas", "alignof", "and", "and_eq", "asm", "atomic_cancel", "atomic_commit", "atomic_noexcept", "auto", "bitand", "bitor", "break", "case", "catch", "class", "co_await", "co_return", "co_yield", "compl", "concept", "const_cast|10", "consteval", "constexpr", "constinit", "continue", "contract_assert", "decltype", "default", "delete", "do", "dynamic_cast|10", "else", "enum", "explicit", "export", "extern", "final", "for", "friend", "goto", "if", "import", "inline", "module", "mutable", "namespace", "new", "noexcept", "not", "not_eq", "operator", "or", "or_eq", "override", "pre", "private", "protected", "post", "public", "reflexpr", "register", "reinterpret_cast|10", "requires", "return", "sizeof", "static_assert", "static_cast|10", "struct", "switch", "synchronized", "template", "this", "thread_local", "throw", "transaction_safe", "transaction_safe_dynamic", "try", "typedef", "typeid", "typename", "union", "using", "virtual", "volatile", "while", "xor", "xor_eq", "_Atomic", "_BitInt"] as Any, "literal": ["NULL", "false", "nullopt", "nullptr", "true", "DIGITAL_MESSAGE", "FIRMATA_STRING", "ANALOG_MESSAGE", "REPORT_DIGITAL", "REPORT_ANALOG", "INPUT_PULLUP", "SET_PIN_MODE", "INTERNAL2V56", "SYSTEM_RESET", "LED_BUILTIN", "INTERNAL1V1", "SYSEX_START", "INTERNAL", "EXTERNAL", "DEFAULT", "OUTPUT", "INPUT", "HIGH", "LOW"] as Any, "built_in": ["_Pragma", "KeyboardController", "MouseController", "SoftwareSerial", "EthernetServer", "EthernetClient", "LiquidCrystal", "RobotControl", "GSMVoiceCall", "EthernetUDP", "EsploraTFT", "HttpClient", "RobotMotor", "WiFiClient", "GSMScanner", "FileSystem", "Scheduler", "GSMServer", "YunClient", "YunServer", "GSMClient", "GSMModem", "Keyboard", "Ethernet", "Console", "GSMBand", "Esplora", "Stepper", "Process", "WiFiUDP", "GSM_SMS", "Mailbox", "USBHost", "Firmata", "PImage", "Client", "Server", "GSMPIN", "FileIO", "Bridge", "Serial", "EEPROM", "Stream", "Mouse", "Audio", "Servo", "File", "Task", "GPRS", "WiFi", "Wire", "TFT", "GSM", "SPI", "SD"] as Any, "_type_hints": ["any", "auto_ptr", "barrier", "binary_semaphore", "bitset", "complex", "condition_variable", "condition_variable_any", "counting_semaphore", "deque", "false_type", "flat_map", "flat_set", "future", "imaginary", "initializer_list", "istringstream", "jthread", "latch", "lock_guard", "multimap", "multiset", "mutex", "optional", "ostringstream", "packaged_task", "pair", "promise", "priority_queue", "queue", "recursive_mutex", "recursive_timed_mutex", "scoped_lock", "set", "shared_future", "shared_lock", "shared_mutex", "shared_timed_mutex", "shared_ptr", "stack", "string_view", "stringstream", "timed_mutex", "thread", "true_type", "tuple", "unique_lock", "unique_ptr", "unordered_map", "unordered_multimap", "unordered_multiset", "unordered_set", "variant", "vector", "weak_ptr", "wstring", "wstring_view"] as Any, "_hints": ["setup", "loop", "runShellCommandAsynchronously", "analogWriteResolution", "retrieveCallingNumber", "printFirmwareVersion", "analogReadResolution", "sendDigitalPortPair", "noListenOnLocalhost", "readJoystickButton", "setFirmwareVersion", "readJoystickSwitch", "scrollDisplayRight", "getVoiceCallStatus", "scrollDisplayLeft", "writeMicroseconds", "delayMicroseconds", "beginTransmission", "getSignalStrength", "runAsynchronously", "getAsynchronously", "listenOnLocalhost", "getCurrentCarrier", "readAccelerometer", "messageAvailable", "sendDigitalPorts", "lineFollowConfig", "countryNameWrite", "runShellCommand", "readStringUntil", "rewindDirectory", "readTemperature", "setClockDivider", "readLightSensor", "endTransmission", "analogReference", "detachInterrupt", "countryNameRead", "attachInterrupt", "encryptionType", "readBytesUntil", "robotNameWrite", "readMicrophone", "robotNameRead", "cityNameWrite", "userNameWrite", "readJoystickY", "readJoystickX", "mouseReleased", "openNextFile", "scanNetworks", "noInterrupts", "digitalWrite", "beginSpeaker", "mousePressed", "isActionDone", "mouseDragged", "displayLogos", "noAutoscroll", "addParameter", "remoteNumber", "getModifiers", "keyboardRead", "userNameRead", "waitContinue", "processInput", "parseCommand", "printVersion", "readNetworks", "writeMessage", "blinkVersion", "cityNameRead", "readMessage", "setDataMode", "parsePacket", "isListening", "setBitOrder", "beginPacket", "isDirectory", "motorsWrite", "drawCompass", "digitalRead", "clearScreen", "serialEvent", "rightToLeft", "setTextSize", "leftToRight", "requestFrom", "keyReleased", "compassRead", "analogWrite", "interrupts", "WiFiServer", "disconnect", "playMelody", "parseFloat", "autoscroll", "getPINUsed", "setPINUsed", "setTimeout", "sendAnalog", "readSlider", "analogRead", "beginWrite", "createChar", "motorsStop", "keyPressed", "tempoWrite", "readButton", "subnetMask", "debugPrint", "macAddress", "writeGreen", "randomSeed", "attachGPRS", "readString", "sendString", "remotePort", "releaseAll", "mouseMoved", "background", "getXChange", "getYChange", "answerCall", "getResult", "voiceCall", "endPacket", "constrain", "getSocket", "writeJSON", "getButton", "available", "connected", "findUntil", "readBytes", "exitValue", "readGreen", "writeBlue", "startLoop", "IPAddress", "isPressed", "sendSysex", "pauseMode", "gatewayIP", "setCursor", "getOemKey", "tuneWrite", "noDisplay", "loadImage", "switchPIN", "onRequest", "onReceive", "changePIN", "playFile", "noBuffer", "parseInt", "overflow", "checkPIN", "knobRead", "beginTFT", "bitClear", "updateIR", "bitWrite", "position", "writeRGB", "highByte", "writeRed", "setSpeed", "readBlue", "noStroke", "remoteIP", "transfer", "shutdown", "hangCall", "beginSMS", "endWrite", "attached", "maintain", "noCursor", "checkReg", "checkPUK", "shiftOut", "isValid", "shiftIn", "pulseIn", "connect", "println", "localIP", "pinMode", "getIMEI", "display", "noBlink", "process", "getBand", "running", "beginSD", "drawBMP", "lowByte", "setBand", "release", "bitRead", "prepare", "pointTo", "readRed", "setMode", "noFill", "remove", "listen", "stroke", "detach", "attach", "noTone", "exists", "buffer", "height", "bitSet", "circle", "config", "cursor", "random", "IRread", "setDNS", "endSMS", "getKey", "micros", "millis", "begin", "print", "write", "ready", "flush", "width", "isPIN", "blink", "clear", "press", "mkdir", "rmdir", "close", "point", "yield", "image", "BSSID", "click", "delay", "read", "text", "move", "peek", "beep", "rect", "line", "open", "seek", "fill", "size", "turn", "stop", "home", "find", "step", "tone", "sqrt", "RSSI", "SSID", "end", "bit", "tan", "cos", "sin", "pow", "map", "abs", "max", "min", "get", "run", "put"] as Any])

    lang.name = "Arduino"
    lang.aliases = ["ino"]
    lang.keywords = keywords1
    lang.illegal = .regex("</")
    lang.classNameAliases = ["function.dispatch": "built_in"]
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.begin = .regex("=")
                    mode.end = .regex(";")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.beginKeywords = "new throw return else"
                    mode.end = .regex(";")
                    return mode
                }(),
            ]
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode1),
                .mode(mode2),
                .mode(mode9),
                .mode(mode13),
                .mode(mode7),
                .mode(mode8),
                .mode(mode10),
                .mode(mode3),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode2),
                        .mode(mode9),
                        .mode(mode13),
                        .mode(mode7),
                        .mode(mode8),
                        .mode(mode10),
                        .mode(mode3),
                        .selfReference,
                    ]
                    mode.relevance = 0
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("function")
            mode.begin = .regex("((?!struct)(decltype\\(auto\\)|(?:[a-zA-Z_]\\w*::)?[a-zA-Z_]\\w*(?:<[^<>]+>)?)[\\*&\\s]+){1,12}(?:[a-zA-Z_]\\w*::)?\\b(?!(?:alignas|alignof|and|and_eq|asm|atomic_cancel|atomic_commit|atomic_noexcept|auto|bitand|bitor|break|case|catch|class|co_await|co_return|co_yield|compl|concept|const_cast|consteval|constexpr|constinit|continue|contract_assert|decltype|default|delete|do|dynamic_cast|else|enum|explicit|export|extern|false|final|for|friend|goto|if|import|inline|module|mutable|namespace|new|noexcept|not|not_eq|nullptr|operator|or|or_eq|override|pre|private|protected|post|public|reflexpr|register|reinterpret_cast|requires|return|sizeof|static_assert|static_cast|struct|switch|synchronized|template|this|thread_local|throw|transaction_safe|transaction_safe_dynamic|true|try|typedef|typeid|typename|union|using|virtual|volatile|while|xor|xor_eq|_Atomic|_BitInt)\\b)[a-zA-Z]\\w*\\s*\\(")
            mode.returnBegin = true
            mode.end = .regex("[{;=]")
            mode.excludeEnd = true
            mode.keywords = keywords1
            mode.illegal = .regex("[^\\w\\s\\*&:<>.]")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("decltype\\(auto\\)")
                    mode.keywords = keywords1
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("(?:[a-zA-Z_]\\w*::)?\\b(?!(?:alignas|alignof|and|and_eq|asm|atomic_cancel|atomic_commit|atomic_noexcept|auto|bitand|bitor|break|case|catch|class|co_await|co_return|co_yield|compl|concept|const_cast|consteval|constexpr|constinit|continue|contract_assert|decltype|default|delete|do|dynamic_cast|else|enum|explicit|export|extern|false|final|for|friend|goto|if|import|inline|module|mutable|namespace|new|noexcept|not|not_eq|nullptr|operator|or|or_eq|override|pre|private|protected|post|public|reflexpr|register|reinterpret_cast|requires|return|sizeof|static_assert|static_cast|struct|switch|synchronized|template|this|thread_local|throw|transaction_safe|transaction_safe_dynamic|true|try|typedef|typeid|typename|union|using|virtual|volatile|while|xor|xor_eq|_Atomic|_BitInt)\\b)[a-zA-Z]\\w*\\s*\\(")
                    mode.returnBegin = true
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("title")
                            mode.begin = .regex("(?:[a-zA-Z_]\\w*::)?[a-zA-Z]\\w*")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("::")
                    mode.relevance = 0
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex(":")
                    mode.endsWithParent = true
                    mode.contains = [
                        .mode(mode3),
                        .mode(mode10),
                    ]
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.relevance = 0
                    mode.match = .regex(",")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.keywords = keywords1
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode7),
                        .mode(mode8),
                        .mode(mode3),
                        .mode(mode10),
                        .mode(mode13),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("\\(")
                            mode.end = .regex("\\)")
                            mode.keywords = keywords1
                            mode.relevance = 0
                            mode.contains = [
                                .selfReference,
                                .mode(mode7),
                                .mode(mode8),
                                .mode(mode3),
                                .mode(mode10),
                                .mode(mode13),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
                .mode(mode13),
                .mode(mode7),
                .mode(mode8),
                .mode(mode2),
                .mode(mode9),
            ]
            return mode
        }()),
        .mode(mode1),
        .mode(mode1),
        .mode(mode2),
        .mode(mode9),
        .mode(mode13),
        .mode(mode7),
        .mode(mode8),
        .mode(mode10),
        .mode(mode3),
        .mode(mode2),
        .mode(mode9),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\b(deque|list|queue|priority_queue|pair|stack|vector|map|set|bitset|multiset|multimap|unordered_map|unordered_set|unordered_multiset|unordered_multimap|array|tuple|optional|variant|function|flat_map|flat_set)\\s*<(?!<)")
            mode.end = .regex(">")
            mode.keywords = keywords1
            mode.contains = [
                .selfReference,
                .mode(mode13),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z]\\w*::")
            mode.keywords = keywords1
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("\\b(?:enum(?:\\s+(?:class|struct))?|class|struct|union)"), .regex("\\s+"), .regex("\\w+")])
            mode.scope = .multi([1: "keyword", 3: "title.class"])
            return mode
        }()),
    ]
    lang.supersetOf = "cpp"

    mode1.scope = .single("function.dispatch")
    mode1.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "_hint": ["abort", "abs", "acos", "apply", "as_const", "asin", "atan", "atan2", "calloc", "ceil", "cerr", "cin", "clog", "cos", "cosh", "cout", "declval", "endl", "exchange", "exit", "exp", "fabs", "floor", "fmod", "forward", "fprintf", "fputs", "free", "frexp", "fscanf", "future", "invoke", "isalnum", "isalpha", "iscntrl", "isdigit", "isgraph", "islower", "isprint", "ispunct", "isspace", "isupper", "isxdigit", "labs", "launder", "ldexp", "log", "log10", "make_pair", "make_shared", "make_shared_for_overwrite", "make_tuple", "make_unique", "malloc", "memchr", "memcmp", "memcpy", "memset", "modf", "move", "pow", "printf", "putchar", "puts", "realloc", "scanf", "sin", "sinh", "snprintf", "sprintf", "sqrt", "sscanf", "std", "stderr", "stdin", "stdout", "strcat", "strchr", "strcmp", "strcpy", "strcspn", "strlen", "strncat", "strncmp", "strncpy", "strpbrk", "strrchr", "strspn", "strstr", "swap", "tan", "tanh", "terminate", "to_underlying", "tolower", "toupper", "vfprintf", "visit", "vprintf", "vsprintf"] as Any])
    mode1.begin = .regex("\\b(?!(?:alignas|alignof|and|and_eq|asm|atomic_cancel|atomic_commit|atomic_noexcept|auto|bitand|bitor|break|case|catch|class|co_await|co_return|co_yield|compl|concept|const_cast|consteval|constexpr|constinit|continue|contract_assert|decltype|default|delete|do|dynamic_cast|else|enum|explicit|export|extern|false|final|for|friend|goto|if|import|inline|module|mutable|namespace|new|noexcept|not|not_eq|nullptr|operator|or|or_eq|override|pre|private|protected|post|public|reflexpr|register|reinterpret_cast|requires|return|sizeof|static_assert|static_cast|struct|switch|synchronized|template|this|thread_local|throw|transaction_safe|transaction_safe_dynamic|true|try|typedef|typeid|typename|union|using|virtual|volatile|while|xor|xor_eq|_Atomic|_BitInt)\\b)[a-zA-Z]\\w*(?=(<[^<>]+>|)\\s*\\()")

    mode2.scope = .single("meta")
    mode2.begin = .regex("#\\s*include\\b")
    mode2.end = .regex("$")
    mode2.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["include"] as Any])
    mode2.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\n")
            return mode
        }()),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("<.*?>")
            return mode
        }()),
        .mode(mode7),
        .mode(mode8),
    ]

    mode3.scope = .single("string")
    mode3.variants = [
        mode4,
        mode5,
        mode6,
    ]

    mode4.begin = .regex("(u8?|U|L)?\"")
    mode4.end = .regex("\"")
    mode4.illegal = .regex("\\n")
    mode4.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode5.begin = .regex("(u8?|U|L)?'(\\\\(x[0-9A-Fa-f]{2}|u[0-9A-Fa-f]{4,8}|[0-7]{3}|\\S)|.)")
    mode5.end = .regex("'")
    mode5.illegal = .regex(".")

    mode6.begin = .regex("(?:u8?|U|L)?R\"([^()\\\\\\s\"]{0,16})\\(")
    mode6.end = .regex("\\)([^()\\\\\\s\"]{0,16})\"")
    mode6.onBegin = GrammarCallbacks.captureDelimiter
    mode6.onEnd = GrammarCallbacks.matchDelimiter

    mode7.scope = .single("comment")
    mode7.begin = .regex("//")
    mode7.end = .regex("$")
    mode7.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\\\n")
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

    mode8.scope = .single("comment")
    mode8.begin = .regex("/\\*")
    mode8.end = .regex("\\*/")
    mode8.contains = [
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

    mode9.scope = .single("meta")
    mode9.end = .regex("$")
    mode9.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["if", "else", "elif", "embed", "endif", "define", "undef", "warning", "error", "line", "pragma", "_Pragma", "ifdef", "ifndef", "elifdef", "elifndef", "include"] as Any])
    mode9.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("#\\s*define\\b")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("number")
                    mode.begin = .regex("[+-]?\\b[0-9](?:'?[0-9])*(?:'\\\\\\n[0-9](?:'?[0-9])*)+")
                    return mode
                }()),
                .mode(mode10),
                .mode(mode11),
                .mode(mode12),
                .mode(mode7),
                .mode(mode8),
            ]
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("#\\s*[a-z]+\\b")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[+-]?\\b[0-9](?:'?[0-9])*(?:'\\\\\\n[0-9](?:'?[0-9])*)*")
                    return mode
                }()),
                .mode(mode11),
                .mode(mode12),
                .mode(mode7),
                .mode(mode8),
            ]
            return mode
        }(),
    ]

    mode10.scope = .single("number")
    mode10.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("[+-]?(?:(?:\\b[0-9](?:'?[0-9])*\\.(?:[0-9](?:'?[0-9])*)?|\\.[0-9](?:'?[0-9])*)(?:[Ee][+-]?[0-9](?:'?[0-9])*)?|\\b[0-9](?:'?[0-9])*[Ee][+-]?[0-9](?:'?[0-9])*|\\b0[Xx](?:[0-9A-Fa-f](?:'?[0-9A-Fa-f])*(?:\\.(?:[0-9A-Fa-f](?:'?[0-9A-Fa-f])*)?)?|\\.[0-9A-Fa-f](?:'?[0-9A-Fa-f])*)[Pp][+-]?[0-9](?:'?[0-9])*)(?:[Ff](?:16|32|64|128)?|(BF|bf)16|[Ll]|)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("[+-]?\\b(?:0[Bb][01](?:'?[01])*|0[Xx][0-9A-Fa-f](?:'?[0-9A-Fa-f])*|0(?:'?[0-7])*|[1-9](?:'?[0-9])*)(?:[Uu](?:LL?|ll?)|[Uu][Zz]?|(?:LL?|ll?)[Uu]?|[Zz][Uu]|)")
            return mode
        }(),
    ]
    mode10.relevance = 0

    mode11.begin = .regex("\\\\\\n")
    mode11.relevance = 0

    mode12.scope = .single("string")
    mode12.variants = [
        mode4,
        mode5,
        mode6,
    ]

    mode13.scope = .single("type")
    mode13.begin = .regex("\\b[a-z\\d_]*_t\\b")

    return lang
}

/// Register arduino language
public extension HighlightJS {
    func registerArduino() {
        registerLanguage("arduino", definition: arduinoLanguage)
    }
}
