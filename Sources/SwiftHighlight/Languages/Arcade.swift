// Auto-generated from highlight.js
// Language: arcade

import Foundation

/// arcade language definition
public func arcadeLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()
    let mode4 = Mode()
    let mode5 = Mode()
    let mode6 = Mode()
    let mode7 = Mode()
    let mode8 = Mode()
    let keywords1: Keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["break", "case", "catch", "continue", "debugger", "do", "else", "export", "for", "function", "if", "import", "in", "new", "of", "return", "switch", "try", "var", "void", "while"] as Any, "literal": ["BackSlash", "DoubleQuote", "ForwardSlash", "Infinity", "NaN", "NewLine", "PI", "SingleQuote", "Tab", "TextFormatting", "false", "null", "true", "undefined"] as Any, "built_in": ["Abs", "Acos", "All", "Angle", "Any", "Area", "AreaGeodetic", "Array", "Asin", "Atan", "Atan2", "Attachments", "Average", "Back", "Bearing", "Boolean", "Buffer", "BufferGeodetic", "Ceil", "Centroid", "ChangeTimeZone", "Clip", "Concatenate", "Console", "Constrain", "Contains", "ConvertDirection", "ConvexHull", "Cos", "Count", "Crosses", "Cut", "Date|0", "DateAdd", "DateDiff", "DateOnly", "Day", "Decode", "DefaultValue", "Densify", "DensifyGeodetic", "Dictionary", "Difference", "Disjoint", "Distance", "DistanceGeodetic", "DistanceToCoordinate", "Distinct", "Domain", "DomainCode", "DomainName", "EnvelopeIntersects", "Equals", "Erase", "Exp", "Expects", "Extent", "Feature", "FeatureInFilter", "FeatureSet", "FeatureSetByAssociation", "FeatureSetById", "FeatureSetByName", "FeatureSetByPortalItem", "FeatureSetByRelationshipClass", "FeatureSetByRelationshipName", "Filter", "FilterBySubtypeCode", "Find", "First|0", "Floor", "FromCharCode", "FromCodePoint", "FromJSON", "Front", "GdbVersion", "Generalize", "Geometry", "GetEnvironment", "GetFeatureSet", "GetFeatureSetInfo", "GetUser", "GroupBy", "Guid", "HasKey", "HasValue", "Hash", "Hour", "IIf", "ISOMonth", "ISOWeek", "ISOWeekday", "ISOYear", "Includes", "IndexOf", "Insert", "Intersection", "Intersects", "IsEmpty", "IsNan", "IsSelfIntersecting", "IsSimple", "KnowledgeGraphByPortalItem", "Left|0", "Length", "Length3D", "LengthGeodetic", "Log", "Lower", "Map", "Max", "Mean", "MeasureToCoordinate", "Mid", "Millisecond", "Min", "Minute", "Month", "MultiPartToSinglePart", "Multipoint", "NearestCoordinate", "NearestVertex", "NextSequenceValue", "None", "Now", "Number", "Offset", "OrderBy", "Overlaps", "Point", "PointToCoordinate", "Polygon", "Polyline", "Pop", "Portal", "Pow", "Proper", "Push", "QueryGraph", "Random", "Reduce", "Relate", "Replace", "Resize", "Reverse", "Right|0", "RingIsClockwise", "Rotate", "Round", "Schema", "Second", "SetGeometry", "Simplify", "Sin", "Slice", "Sort", "Splice", "Split", "Sqrt", "StandardizeFilename", "StandardizeGuid", "Stdev", "SubtypeCode", "SubtypeName", "Subtypes", "Sum", "SymmetricDifference", "Tan", "Text", "Time", "TimeZone", "TimeZoneOffset", "Timestamp", "ToCharCode", "ToCodePoint", "ToHex", "ToLocal", "ToUTC", "Today", "Top|0", "Touches", "TrackAccelerationAt", "TrackAccelerationWindow", "TrackCurrentAcceleration", "TrackCurrentDistance", "TrackCurrentSpeed", "TrackCurrentTime", "TrackDistanceAt", "TrackDistanceWindow", "TrackDuration", "TrackFieldWindow", "TrackGeometryWindow", "TrackIndex", "TrackSpeedAt", "TrackSpeedWindow", "TrackStartTime", "TrackWindow", "Trim", "TypeOf", "Union", "Upper", "UrlEncode", "Variance", "Week", "Weekday", "When|0", "Within", "Year|0"] as Any])

    lang.name = "ArcGIS Arcade"
    lang.caseInsensitive = true
    lang.keywords = keywords1
    lang.contains = [
        .mode(mode1),
        .mode(mode3),
        .mode(mode4),
        .mode(mode7),
        .mode(mode8),
        .mode({
            let mode = Mode()
            mode.scope = .single("symbol")
            mode.begin = .regex("\\$(?:aggregatedFeatures|analytic|config|datapoint|datastore|editcontext|feature|featureSet|feedfeature|fencefeature|fencenotificationtype|graph|join|layer|locationupdate|map|measure|measure|originalFeature|record|reference|rowindex|sourcedatastore|sourcefeature|sourcelayer|target|targetdatastore|targetfeature|targetlayer|userInput|value|variables|view)")
            return mode
        }()),
        .mode(mode5),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[{,]\\s*")
            mode.relevance = 0
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[A-Za-z_][0-9A-Za-z_]*\\s*:")
                    mode.returnBegin = true
                    mode.relevance = 0
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("attr")
                            mode.begin = .regex("[A-Za-z_][0-9A-Za-z_]*")
                            mode.relevance = 0
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("(!|!=|!==|%|%=|&|&&|&=|\\*|\\*=|\\+|\\+=|,|-|-=|/=|/|:|;|<<|<<=|<=|<|===|==|=|>>>=|>>=|>=|>>>|>>|>|\\?|\\[|\\{|\\(|\\^|\\^=|\\||\\|=|\\|\\||~|\\b(return)\\b)\\s*")
            mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "return" as Any])
            mode.contains = [
                .mode(mode7),
                .mode(mode8),
                .mode(mode6),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("function")
                    mode.begin = .regex("(\\(.*?\\)|[A-Za-z_][0-9A-Za-z_]*)\\s*=>")
                    mode.returnBegin = true
                    mode.end = .regex("\\s*=>")
                    mode.contains = [
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("params")
                            mode.variants = [
                                {
                                    let mode = Mode()
                                    mode.begin = .regex("[A-Za-z_][0-9A-Za-z_]*")
                                    return mode
                                }(),
                                {
                                    let mode = Mode()
                                    mode.begin = .regex("\\(\\s*\\)")
                                    return mode
                                }(),
                                {
                                    let mode = Mode()
                                    mode.begin = .regex("\\(")
                                    mode.end = .regex("\\)")
                                    mode.excludeBegin = true
                                    mode.excludeEnd = true
                                    mode.keywords = keywords1
                                    mode.contains = [
                                        .mode(mode1),
                                        .mode(mode3),
                                        .mode(mode4),
                                        .mode(mode5),
                                        .mode(mode6),
                                        .mode(mode8),
                                        .mode(mode7),
                                    ]
                                    return mode
                                }(),
                            ]
                            return mode
                        }()),
                    ]
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "function"
            mode.end = .regex("\\{")
            mode.excludeEnd = true
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("[A-Za-z_][0-9A-Za-z_]*")
                    mode.relevance = 0
                    mode.scope = .single("title.function")
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.scope = .single("params")
                    mode.begin = .regex("\\(")
                    mode.end = .regex("\\)")
                    mode.excludeBegin = true
                    mode.excludeEnd = true
                    mode.contains = [
                        .mode(mode1),
                        .mode(mode3),
                        .mode(mode4),
                        .mode(mode5),
                        .mode(mode6),
                        .mode(mode8),
                        .mode(mode7),
                    ]
                    return mode
                }()),
            ]
            mode.illegal = .regex("\\[|%")
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\$[(.]")
            return mode
        }()),
    ]
    lang.illegal = .regex("#(?!!)")

    mode1.scope = .single("string")
    mode1.begin = .regex("'")
    mode1.end = .regex("'")
    mode1.illegal = .regex("\\n")
    mode1.contains = [
        .mode(mode2),
    ]

    mode2.begin = .regex("\\\\[\\s\\S]")
    mode2.relevance = 0

    mode3.scope = .single("string")
    mode3.begin = .regex("\"")
    mode3.end = .regex("\"")
    mode3.illegal = .regex("\\n")
    mode3.contains = [
        .mode(mode2),
    ]

    mode4.scope = .single("string")
    mode4.begin = .regex("`")
    mode4.end = .regex("`")
    mode4.contains = [
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.scope = .single("subst")
            mode.begin = .regex("\\$\\{")
            mode.end = .regex("\\}")
            mode.keywords = keywords1
            mode.contains = [
                .mode(mode1),
                .mode(mode3),
                .mode(mode4),
                .mode(mode5),
                .mode(mode6),
            ]
            return mode
        }()),
    ]

    mode5.scope = .single("number")
    mode5.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("\\b(0[bB][01]+)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\\b(0[oO][0-7]+)")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            return mode
        }(),
    ]
    mode5.relevance = 0

    mode6.scope = .single("regexp")
    mode6.begin = .regex("\\/(?=[^/\\n]*\\/)")
    mode6.end = .regex("\\/[gimuy]*")
    mode6.contains = [
        .mode(mode2),
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\[")
            mode.end = .regex("\\]")
            mode.relevance = 0
            mode.contains = [
                .mode(mode2),
            ]
            return mode
        }()),
    ]

    mode7.scope = .single("comment")
    mode7.begin = .regex("//")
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

    return lang
}

/// Register arcade language
public extension HighlightJS {
    func registerArcade() {
        registerLanguage("arcade", definition: arcadeLanguage)
    }
}
