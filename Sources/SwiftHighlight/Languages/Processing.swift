// Auto-generated from highlight.js
// Language: processing

import Foundation

/// processing language definition
public func processingLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()

    lang.name = "Processing"
    lang.aliases = ["pde"]
    lang.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": ["abstract", "assert", "break", "case", "catch", "const", "continue", "default", "else", "enum", "final", "finally", "for", "if", "import", "instanceof", "native", "new", "package", "private", "protected", "public", "return", "static", "strictfp", "switch", "synchronized", "throw", "throws", "transient", "try", "void", "volatile", "while"] as Any, "literal": "P2D P3D HALF_PI PI QUARTER_PI TAU TWO_PI null true false" as Any, "title": "setup draw" as Any, "variable": "super this" as Any, "built_in": ["displayHeight", "displayWidth", "mouseY", "mouseX", "mousePressed", "pmouseX", "pmouseY", "key", "keyCode", "pixels", "focused", "frameCount", "frameRate", "height", "width", "size", "createGraphics", "beginDraw", "createShape", "loadShape", "PShape", "arc", "ellipse", "line", "point", "quad", "rect", "triangle", "bezier", "bezierDetail", "bezierPoint", "bezierTangent", "curve", "curveDetail", "curvePoint", "curveTangent", "curveTightness", "shape", "shapeMode", "beginContour", "beginShape", "bezierVertex", "curveVertex", "endContour", "endShape", "quadraticVertex", "vertex", "ellipseMode", "noSmooth", "rectMode", "smooth", "strokeCap", "strokeJoin", "strokeWeight", "mouseClicked", "mouseDragged", "mouseMoved", "mouseReleased", "mouseWheel", "keyPressed", "keyPressedkeyReleased", "keyTyped", "print", "println", "save", "saveFrame", "day", "hour", "millis", "minute", "month", "second", "year", "background", "clear", "colorMode", "fill", "noFill", "noStroke", "stroke", "alpha", "blue", "brightness", "green", "hue", "lerpColor", "red", "saturation", "modelX", "modelY", "modelZ", "screenX", "screenY", "screenZ", "ambient", "emissive", "shininess", "specular", "add", "createImage", "beginCamera", "camera", "endCamera", "frustum", "ortho", "perspective", "printCamera", "printProjection", "cursor", "noCursor", "exit", "loop", "noLoop", "popStyle", "pushStyle", "redraw", "binary", "hex", "str", "unbinary", "unhex", "join", "match", "matchAll", "nf", "nfc", "nfp", "nfs", "split", "splitTokens", "trim", "append", "arrayCopy", "concat", "expand", "reverse", "shorten", "sort", "splice", "subset", "box", "sphere", "sphereDetail", "createInput", "createReader", "loadBytes", "loadJSONArray", "loadJSONObject", "loadStrings", "loadTable", "loadXML", "open", "parseXML", "saveTable", "selectFolder", "selectInput", "beginRaw", "beginRecord", "createOutput", "createWriter", "endRaw", "endRecord", "PrintWritersaveBytes", "saveJSONArray", "saveJSONObject", "saveStream", "saveStrings", "saveXML", "selectOutput", "popMatrix", "printMatrix", "pushMatrix", "resetMatrix", "rotate", "rotateX", "rotateY", "rotateZ", "scale", "shearX", "shearY", "translate", "ambientLight", "directionalLight", "lightFalloff", "lights", "lightSpecular", "noLights", "normal", "pointLight", "spotLight", "image", "imageMode", "loadImage", "noTint", "requestImage", "tint", "texture", "textureMode", "textureWrap", "blend", "copy", "filter", "get", "loadPixels", "set", "updatePixels", "blendMode", "loadShader", "PShaderresetShader", "shader", "createFont", "loadFont", "text", "textFont", "textAlign", "textLeading", "textMode", "textSize", "textWidth", "textAscent", "textDescent", "abs", "ceil", "constrain", "dist", "exp", "floor", "lerp", "log", "mag", "map", "max", "min", "norm", "pow", "round", "sq", "sqrt", "acos", "asin", "atan", "atan2", "cos", "degrees", "radians", "sin", "tan", "noise", "noiseDetail", "noiseSeed", "random", "randomGaussian", "randomSeed", "BufferedReader", "PVector", "PFont", "PImage", "PGraphics", "HashMap", "String", "Array", "FloatDict", "ArrayList", "FloatList", "IntDict", "IntList", "JSONArray", "JSONObject", "Object", "StringDict", "StringList", "Table", "TableRow", "XML"] as Any, "type": ["boolean", "byte", "char", "color", "double", "float", "int", "long", "short"] as Any])
    lang.contains = [
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .array([.regex("class"), .regex("\\s+"), .regex("[a-zA-Z]\\w*"), .regex("\\s+"), .regex("extends"), .regex("\\s+"), .regex("[a-zA-Z]\\w*")])
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.match = .array([.regex("class"), .regex("\\s+"), .regex("[a-zA-Z]\\w*")])
                    return mode
                }(),
            ]
            mode.scope = .multi([1: "keyword", 3: "title.class", 5: "keyword", 7: "title.class.inherited"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.match = .array([.regex("new\\s+"), .regex("[a-zA-Z]\\w*")])
            mode.scope = .multi([1: "keyword", 2: "class.title"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.variants = [
                {
                    let mode = Mode()
                    mode.match = .regex("(?:displayHeight|displayWidth|mouseY|mouseX|mousePressed|pmouseX|pmouseY|key|keyCode|pixels|focused|frameCount|frameRate|height|width|size|createGraphics|beginDraw|createShape|loadShape|PShape|arc|ellipse|line|point|quad|rect|triangle|bezier|bezierDetail|bezierPoint|bezierTangent|curve|curveDetail|curvePoint|curveTangent|curveTightness|shape|shapeMode|beginContour|beginShape|bezierVertex|curveVertex|endContour|endShape|quadraticVertex|vertex|ellipseMode|noSmooth|rectMode|smooth|strokeCap|strokeJoin|strokeWeight|mouseClicked|mouseDragged|mouseMoved|mousePressed|mouseReleased|mouseWheel|keyPressed|keyPressedkeyReleased|keyTyped|print|println|save|saveFrame|day|hour|millis|minute|month|second|year|background|clear|colorMode|fill|noFill|noStroke|stroke|alpha|blue|brightness|color|green|hue|lerpColor|red|saturation|modelX|modelY|modelZ|screenX|screenY|screenZ|ambient|emissive|shininess|specular|add|createImage|beginCamera|camera|endCamera|frustum|ortho|perspective|printCamera|printProjection|cursor|frameRate|noCursor|exit|loop|noLoop|popStyle|pushStyle|redraw|binary|boolean|byte|char|float|hex|int|str|unbinary|unhex|join|match|matchAll|nf|nfc|nfp|nfs|split|splitTokens|trim|append|arrayCopy|concat|expand|reverse|shorten|sort|splice|subset|box|sphere|sphereDetail|createInput|createReader|loadBytes|loadJSONArray|loadJSONObject|loadStrings|loadTable|loadXML|open|parseXML|saveTable|selectFolder|selectInput|beginRaw|beginRecord|createOutput|createWriter|endRaw|endRecord|PrintWritersaveBytes|saveJSONArray|saveJSONObject|saveStream|saveStrings|saveXML|selectOutput|popMatrix|printMatrix|pushMatrix|resetMatrix|rotate|rotateX|rotateY|rotateZ|scale|shearX|shearY|translate|ambientLight|directionalLight|lightFalloff|lights|lightSpecular|noLights|normal|pointLight|spotLight|image|imageMode|loadImage|noTint|requestImage|tint|texture|textureMode|textureWrap|blend|copy|filter|get|loadPixels|set|updatePixels|blendMode|loadShader|PShaderresetShader|shader|createFont|loadFont|text|textFont|textAlign|textLeading|textMode|textSize|textWidth|textAscent|textDescent|abs|ceil|constrain|dist|exp|floor|lerp|log|mag|map|max|min|norm|pow|round|sq|sqrt|acos|asin|atan|atan2|cos|degrees|radians|sin|tan|noise|noiseDetail|noiseSeed|random|randomGaussian|randomSeed)(?=\\s*\\()")
                    mode.scope = .single("built_in")
                    return mode
                }(),
                {
                    let mode = Mode()
                    mode.relevance = 0
                    mode.match = .regex("\\b(?!for|if|while)[a-zA-Z]\\w*(?=\\s*\\()")
                    mode.scope = .single("title.function")
                    return mode
                }(),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.relevance = 0
            mode.match = .array([.regex("\\."), .regex("[a-zA-Z]\\w*")])
            mode.scope = .multi([2: "property"])
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("comment")
            mode.begin = .regex("//")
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
            mode.begin = .regex("'")
            mode.end = .regex("'")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode1),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("string")
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            mode.illegal = .regex("\\n")
            mode.contains = [
                .mode(mode1),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.scope = .single("number")
            mode.begin = .regex("(-?)(\\b0[xX][a-fA-F0-9]+|(\\b\\d+(\\.\\d*)?|\\.\\d+)([eE][-+]?\\d+)?)")
            mode.relevance = 0
            return mode
        }()),
    ]

    mode1.begin = .regex("\\\\[\\s\\S]")
    mode1.relevance = 0

    return lang
}

/// Register processing language
public extension HighlightJS {
    func registerProcessing() {
        registerLanguage("processing", definition: processingLanguage)
    }
}
