import SwiftUI
import SwiftHighlight
import AppKit

class AppDelegate: NSObject, NSApplicationDelegate {
    var fileFromArgs: URL?

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)

        // SwiftUI's WindowGroup won't create a window when NSApplication
        // intercepts file path arguments. Fall back to creating one manually.
        DispatchQueue.main.async { [self] in
            if NSApp.windows.isEmpty || NSApp.windows.allSatisfy({ !$0.isVisible }) {
                let view = ContentView(initialURL: fileFromArgs)
                let window = NSWindow(
                    contentRect: NSRect(x: 0, y: 0, width: 900, height: 700),
                    styleMask: [.titled, .closable, .resizable, .miniaturizable],
                    backing: .buffered,
                    defer: false
                )
                window.title = "TestApp"
                window.contentView = NSHostingView(rootView: view)
                window.center()
                window.makeKeyAndOrderFront(nil)
            }
        }
    }

    func application(_ sender: NSApplication, openFiles filenames: [String]) {
        if let path = filenames.first {
            fileFromArgs = URL(fileURLWithPath: path)
        }
        sender.reply(toOpenOrPrint: .success)
    }
}

@main
struct TestApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var delegate

    var body: some Scene {
        WindowGroup {
            ContentView(initialURL: nil)
        }
    }
}

enum ThemeChoice: String, CaseIterable, Identifiable {
    case github = "GitHub"
    case xcode = "Xcode"
    case vs = "VS Code"

    var id: String { rawValue }

    var pair: ThemePair {
        switch self {
        case .github: .github
        case .xcode: .xcode
        case .vs: .vs
        }
    }
}

struct ContentView: View {
    let initialURL: URL?
    @State private var code: AttributedString = AttributedString("Open a file to highlight...")
    @State private var fileName: String = "No file selected"
    @State private var detectedLanguage: String = "–"
    @State private var showFileImporter = false
    @State private var themeChoice: ThemeChoice = .github
    @State private var currentFile: (source: String, fileExtension: String)?
    @State private var highlightID = UUID()
    @Environment(\.colorScheme) private var colorScheme

    private let hljs: HighlightJS = {
        let h = HighlightJS()
        Languages.registerAll(h)
        return h
    }()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            toolbar
            Divider()
            codeView
        }
        .frame(minWidth: 600, minHeight: 400)
        .fileImporter(
            isPresented: $showFileImporter,
            allowedContentTypes: [.item],
            allowsMultipleSelection: false
        ) { result in
            handleFile(result)
        }
        .task {
            if let url = initialURL {
                await loadFile(at: url)
            }
        }
        .onChange(of: themeChoice) { _ in
            Task { await rehighlight() }
        }
        .onChange(of: colorScheme) { _ in
            Task { await rehighlight() }
        }
    }

    private var toolbar: some View {
        HStack {
            Button("Open File...") { showFileImporter = true }
                .keyboardShortcut("o")
            Picker("Theme", selection: $themeChoice) {
                ForEach(ThemeChoice.allCases) { choice in
                    Text(choice.rawValue).tag(choice)
                }
            }
            .pickerStyle(.segmented)
            .frame(width: 200)
            .labelsHidden()
            Spacer()
            Text(fileName).foregroundStyle(.secondary)
            Text("Language: \(detectedLanguage)")
                .foregroundStyle(.secondary)
                .padding(.leading, 8)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .fixedSize(horizontal: false, vertical: true)
    }

    private var currentTheme: Theme {
        colorScheme == .dark ? themeChoice.pair.dark : themeChoice.pair.light
    }

    private var codeView: some View {
        ScrollView([.horizontal, .vertical]) {
            Text(code)
                .textSelection(.enabled)
                .font(.system(.body, design: .monospaced))
                .padding(12)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
        .background(Color(nsColor: currentTheme.backgroundColor ?? .textBackgroundColor))
    }

    private func handleFile(_ result: Result<[URL], Error>) {
        guard case .success(let urls) = result, let url = urls.first else { return }
        Task { await loadFile(at: url) }
    }

    private func loadFile(at url: URL) async {
        let data: Data? = {
            let hasAccess = url.startAccessingSecurityScopedResource()
            defer {
                if hasAccess { url.stopAccessingSecurityScopedResource() }
            }
            return try? Data(contentsOf: url)
        }()

        fileName = url.lastPathComponent
        guard let data, let source = String(data: data, encoding: .utf8) else {
            currentFile = nil
            highlightID = UUID()
            detectedLanguage = "–"
            code = AttributedString("Failed to read file.")
            return
        }
        currentFile = (source, url.pathExtension.lowercased())
        await rehighlight()
    }

    private func rehighlight() async {
        guard let (source, ext) = currentFile else { return }
        let requestID = UUID()
        highlightID = requestID
        let theme = currentTheme
        let highlighter = hljs

        let (attr, lang) = await Task.detached {
            if !ext.isEmpty, highlighter.getLanguage(ext) != nil {
                let attr = highlighter.highlightAttributedString(source, language: ext, theme: theme)
                return (attr, highlighter.getLanguage(ext)?.name ?? ext)
            } else {
                let (attr, lang) = highlighter.highlightAutoAttributedString(source, theme: theme)
                return (attr, lang ?? "auto")
            }
        }.value

        guard requestID == highlightID else { return }
        detectedLanguage = lang
        code = attr
    }
}
