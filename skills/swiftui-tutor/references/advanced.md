# Advanced SwiftUI and Shipping

Level 6. Contents:
1. Identity, lifetime, dependencies
2. Performance
3. Custom layout
4. Drawing, custom animation, shaders
5. Widgets and Live Activities
6. App Intents
7. Multiplatform
8. UIKit/AppKit interop
9. Foundation Models (on-device AI)
10. Document apps
11. What's new: 2025 (iOS 26) and 2026 (iOS 27) releases
12. Shipping to the App Store

---

## 1. Identity, lifetime, dependencies

Three questions explain almost every "why did my view reset / re-render" bug:

- **Identity** — structural (position in the tree, including which branch of an `if`)
  or explicit (`.id(x)`, `ForEach` ids). Different identity = different view, fresh
  `@State`, transition instead of animation.
- **Lifetime** — `@State` lives as long as the identity. `.id(newValue)` on purpose
  resets a view; by accident it destroys state.
- **Dependencies** — a `body` re-runs when anything it read changes: its stored
  properties (from the parent), `@State`, `@Environment` values, observed properties.

Consequences:
- Prefer modifiers over `if` branches for toggling appearance
  (`.opacity(isOn ? 1 : 0)` keeps identity; `if isOn { X } else { X }` makes two views).
- Avoid "conditional modifier" extensions (`.if(cond) { $0.foo() }`) — they create
  branch identity and break animations.
- `Self._printChanges()` inside `body` (debug only) prints why a view re-rendered.

## 2. Performance

- Keep `body` cheap and pure: no sorting big arrays, no formatter creation, no I/O.
  Precompute in the model.
- Lazy containers (`List`, `LazyVStack`, `LazyVGrid`) for long collections.
- Split big views so each reads only the state it needs; with `@Observable`, a view
  reading `model.title` won't update for `model.items`.
- Pass only what a child needs (a value, not the whole store) to narrow dependencies.
- Avoid `AnyView` in hot paths; it hides structure from the diffing.
- Images: downsample large images; don't decode on the main actor.
- Measure: Instruments → SwiftUI template (Xcode 26 rebuilt it: long view body
  updates, update causes, hitches). Xcode 27 adds improved data-flow performance.

## 3. Custom layout

```swift
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0, widest: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0; y += rowHeight + spacing; rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
            widest = max(widest, x - spacing)
        }
        return CGSize(width: widest, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX, y = bounds.minY, rowHeight: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX, x > bounds.minX {
                x = bounds.minX; y += rowHeight + spacing; rowHeight = 0
            }
            view.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}

#Preview {
    FlowLayout {
        ForEach(["Swift", "SwiftUI", "Observation", "SwiftData", "Testing", "WidgetKit"], id: \.self) {
            Text($0).padding(.horizontal, 12).padding(.vertical, 6)
                .background(.tint.opacity(0.15), in: .capsule)
        }
    }
    .padding()
}
```

Also teach: `alignmentGuide`, custom `HorizontalAlignment`, `LayoutValueKey`, and
`AnyLayout` for animated layout switching.

## 4. Drawing, custom animation, shaders

```swift
struct Wave: Shape {
    var phase: Double
    var animatableData: Double { get { phase } set { phase = newValue } }

    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: 0, y: rect.midY))
            for x in stride(from: 0, through: rect.width, by: 2) {
                let y = rect.midY + sin((x / rect.width * 2 * .pi) + phase) * rect.height / 4
                p.addLine(to: CGPoint(x: x, y: y))
            }
        }
    }
}
```

- iOS 26: the `@Animatable` macro synthesises `animatableData` for a struct's
  animatable stored properties (`@AnimatableIgnored` to exclude one).
- `Canvas { context, size in ... }` for many drawn elements; `TimelineView(.animation)`
  for per-frame updates.
- Metal shaders (iOS 17+): write a `[[ stitchable ]]` function in a `.metal` file, then
  `.colorEffect(ShaderLibrary.myShader(.float(time)))`, `.distortionEffect`,
  `.layerEffect`.

## 5. Widgets and Live Activities

```swift
import WidgetKit
import SwiftUI

struct CountEntry: TimelineEntry { let date: Date; let count: Int }

struct CountProvider: TimelineProvider {
    func placeholder(in context: Context) -> CountEntry { .init(date: .now, count: 0) }
    func getSnapshot(in context: Context, completion: @escaping (CountEntry) -> Void) {
        completion(.init(date: .now, count: 3))
    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<CountEntry>) -> Void) {
        completion(Timeline(entries: [.init(date: .now, count: 3)], policy: .after(.now.addingTimeInterval(3600))))
    }
}

struct CountWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "CountWidget", provider: CountProvider()) { entry in
            VStack { Text("\(entry.count)").font(.largeTitle.bold()); Text("lessons left") }
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Lessons")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
```

- Widgets are a separate extension target; share data via an App Group (shared
  `UserDefaults(suiteName:)` or a shared SwiftData store).
- Interactive widgets (iOS 17): `Button(intent:)`/`Toggle(isOn:intent:)` with App Intents.
- Live Activities use ActivityKit with `ActivityConfiguration` and Dynamic Island regions.
- Refresh from the app: `WidgetCenter.shared.reloadAllTimelines()`.

## 6. App Intents

```swift
import AppIntents

struct StartLessonIntent: AppIntent {
    static let title: LocalizedStringResource = "Start Next Lesson"
    static let openAppWhenRun = true

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        .result(dialog: "Opening your next SwiftUI lesson.")
    }
}

struct TutorShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(intent: StartLessonIntent(),
                    phrases: ["Start a lesson in \(.applicationName)"],
                    shortTitle: "Start Lesson", systemImageName: "book")
    }
}
```

App Intents power Siri, Shortcuts, Spotlight, Action button, Control Center controls
(iOS 18 `ControlWidget`) and interactive widgets. `AppEntity` + `EntityQuery` expose
your data; `@Parameter` takes input.

## 7. Multiplatform

- **macOS**: `Settings { SettingsView() }` scene, `MenuBarExtra`, `.commands { }`,
  `Window` / `openWindow`, `.keyboardShortcut`, `Table`, `.inspector`.
- **watchOS**: small, glanceable; `NavigationStack`, `TabView` vertical paging,
  `.digitalCrownRotation`; complications are widgets.
- **visionOS**: windows, volumes (`.windowStyle(.volumetric)`), `ImmersiveSpace`,
  `RealityView { content in ... }`, `Model3D`, ornaments; hover effects.
- Share code with `#if os(iOS)` sparingly; prefer adaptive components.

## 8. UIKit/AppKit interop

```swift
import SafariServices

struct SafariView: UIViewControllerRepresentable {
    let url: URL
    func makeUIViewController(context: Context) -> SFSafariViewController { .init(url: url) }
    func updateUIViewController(_ vc: SFSafariViewController, context: Context) { }
}
```

- `UIViewRepresentable` / `UIViewControllerRepresentable` wrap UIKit in SwiftUI; use a
  `Coordinator` for delegates.
- `UIHostingController(rootView:)` puts SwiftUI inside UIKit (common in existing apps).
- iOS 26 added a native SwiftUI `WebView(url:)` / `WebPage` (WebKit), so wrapping
  `WKWebView` is no longer necessary there.

## 9. Foundation Models (iOS 26+, Apple Intelligence devices)

```swift
import FoundationModels

@Generable
struct StudyCard {
    @Guide(description: "A short question about SwiftUI")
    var question: String
    var answer: String
}

func makeCard(topic: String) async throws -> StudyCard {
    let session = LanguageModelSession(instructions: "You write concise study cards.")
    let response = try await session.respond(to: "Make a card about \(topic)",
                                             generating: StudyCard.self)
    return response.content
}
```

- Check `SystemLanguageModel.default.availability` first and design a fallback; the
  model runs on-device, is private, and works offline, but is small — good for
  summarising, extracting, classifying, short generation; not for world knowledge.
- Tool calling via the `Tool` protocol; streaming with `streamResponse`.

## 10. Document apps

`DocumentGroup` with `FileDocument` (value) or `ReferenceFileDocument` (class) gives
open/save/autosave/Files integration. The 2027 SDK (iOS 27) adds a richer document
API: `DocumentGroupLaunchScene` with `NewDocumentButton(_:source:)` and
`DocumentCreationSource`, and `WritableDocument`/`ReadableDocument` with async
`DocumentWriter`/`DocumentReader` that write snapshots off the main actor. These are
new — check the "Creating a document-based app" documentation for exact signatures
before teaching details.

## 11. What's new

**2025 releases (iOS/iPadOS/macOS/watchOS/tvOS/visionOS 26, Xcode 26, Swift 6.2)**
- Liquid Glass design; `glassEffect`, `GlassEffectContainer`, `.buttonStyle(.glass)`.
- Tab bar minimize, `tabViewBottomAccessory`, search tab role, `ToolbarSpacer`.
- `WebView`/`WebPage`; rich text editing with `TextEditor` + `AttributedString`.
- `@Animatable` macro; 3D layout on visionOS; `Chart3D` in Swift Charts.
- Foundation Models framework; new SwiftUI Instrument; approachable concurrency.

**2026 releases (iOS 27 etc., Xcode 27)** — from WWDC26 "What's new in SwiftUI":
- `@State` is now a macro: class values in `@State` initialise once per view lifetime
  (back-deployed to iOS 17). Source break: a default value plus assignment in `init`
  now errors — remove the default (see Technote TN3211).
- Builders unified as `ContentBuilder` (evolution of `ViewBuilder`), faster
  type-checking and builds.
- Toolbars: `.toolbarMinimizeBehavior(.onScrollDown, for: .navigationBar)`,
  `.visibilityPriority(.high)`, `ToolbarOverflowMenu`, `.topBarPinnedTrailing`.
- Reordering anywhere: `.reorderable()` on `ForEach` + `.reorderContainer(for:)` on
  the container (lists, grids, custom layouts; watchOS too).
- `swipeActionsContainer()` so `.swipeActions` works outside `List`.
- `confirmationDialog`/`alert` with `item:` bindings.
- `Tab(role: .prominent)`; `@Environment(\.appearsActive)`; menu icons via
  `.labelStyle(.titleAndIcon)`.
- `AsyncImage` uses HTTP caching by default; `.asyncImageURLSession(_:)`.
- Resizable iPhone apps; Xcode 27 previews with resize handles.
- Xcode 27 ships agent skills for SwiftUI in its coding assistant.

The iOS 27 items come from beta-era session material. Treat exact signatures as
"verify in the docs" until the student's Xcode confirms them.

## 12. Shipping to the App Store

1. Apple Developer Program membership (paid, yearly).
2. Unique bundle ID; automatic signing in Xcode.
3. App icon (single 1024 pt icon; iOS 26 Icon Composer for layered Liquid Glass icons).
4. Privacy: purpose strings in Info.plist for camera/location/etc.; privacy manifest
   (`PrivacyInfo.xcprivacy`) for required-reason APIs; App Store privacy "nutrition"
   labels.
5. Product → Archive → Distribute → App Store Connect; TestFlight for internal and
   external testers (external needs a beta review).
6. Store listing: screenshots for required device sizes, description, keywords,
   support URL, age rating.
7. Read the App Review Guidelines; the common rejections are crashes, placeholder
   content, missing account deletion for apps with sign-up, and misleading metadata.
8. After launch: Xcode Organizer crash reports and metrics, App Store Connect analytics.
