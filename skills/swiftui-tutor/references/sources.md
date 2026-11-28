# Sources and Version History

## Authoritative sources (recommend these first)

Apple
- SwiftUI documentation — https://developer.apple.com/documentation/swiftui
- SwiftUI tutorials ("Introducing SwiftUI", Landmarks) — https://developer.apple.com/tutorials/swiftui
- Develop in Swift tutorials (beginner path) — https://developer.apple.com/tutorials/develop-in-swift
- Sample code: "Food Truck", "Backyard Birds", "Landmarks: Building an app with Liquid
  Glass" — linked from the SwiftUI docs
- Human Interface Guidelines — https://developer.apple.com/design/human-interface-guidelines
- WWDC videos — https://developer.apple.com/videos (search by topic; each session has
  code and transcripts)
- WWDC26 SwiftUI guide — https://developer.apple.com/wwdc26/guides/swiftui/
- "What's new in SwiftUI" WWDC26 — https://developer.apple.com/videos/play/wwdc2026/269
- TN3211, State/ContentBuilder source incompatibilities —
  https://developer.apple.com/documentation/Technotes/tn3211-resolving-swiftUI-source-incompatibilities-for-state-and-contentbuilder
- App Review Guidelines — https://developer.apple.com/app-store/review/guidelines/
- Swift Playgrounds (iPad/Mac) for learners without full Xcode

Swift language
- The Swift Programming Language (book) — https://docs.swift.org/swift-book/
- Swift.org, including concurrency migration guide — https://www.swift.org/documentation/
- Swift Evolution proposals — https://github.com/swiftlang/swift-evolution
- Swift Forums — https://forums.swift.org

University course
- Stanford CS193p, Developing Applications for iOS using SwiftUI (Spring 2025 lectures
  free online) — https://cs193p.stanford.edu. Recorded before iOS 26, so no Liquid
  Glass; still the best structured lecture series on SwiftUI thinking (MVVM, memory
  game, animation, SwiftData, multithreading).

Well-regarded community resources (secondary; verify against Apple docs)
- Hacking with Swift: 100 Days of SwiftUI, SwiftUI by Example (Paul Hudson)
- Swift by Sundell; SwiftLee (Antoine van der Lee); Donny Wals (concurrency, SwiftData)
- objc.io "Thinking in SwiftUI" (layout and identity, by Chris Eidhof & Florian Kugler)
- Kodeco (formerly raywenderlich.com) books and courses
- Point-Free (The Composable Architecture, advanced Swift)
- Sean Allen, Stewart Lynch (YouTube)

Tools
- Xcode (Mac App Store), SF Symbols app, Accessibility Inspector, Instruments,
  Icon Composer (Xcode 26+), Create ML.

## Version history: what arrived when

| Year (WWDC) | OS | Highlights for learners |
|---|---|---|
| 2019 | iOS 13 | SwiftUI 1.0: views, stacks, `@State`, `@Binding`, `ObservableObject`, `NavigationView` |
| 2020 | iOS 14 | `App`/`Scene` lifecycle, `@StateObject`, `LazyVGrid`, `@AppStorage`, widgets |
| 2021 | iOS 15 | `.task`, `AsyncImage`, `.refreshable`, `.searchable`, `@FocusState`, `.swipeActions`, materials |
| 2022 | iOS 16 | `NavigationStack`/`NavigationSplitView`, `Layout` protocol, `Grid`, `ViewThatFits`, Swift Charts, `ShareLink` |
| 2023 | iOS 17 | `@Observable`, SwiftData, `#Preview`, new `onChange`, `PhaseAnimator`/`KeyframeAnimator`, scroll APIs, `ContentUnavailableView`, `sensoryFeedback`, `inspector`, shaders, interactive widgets |
| 2024 | iOS 18 | `Tab` API, zoom navigation transition, `MeshGradient`, `@Previewable`, `@Entry`, `onGeometryChange` (back-deployed), Swift 6 + Swift Testing, ControlWidget |
| 2025 | iOS 26 | Liquid Glass, `glassEffect`, `WebView`, rich `TextEditor`, `@Animatable`, Foundation Models, Swift 6.2 approachable concurrency, new SwiftUI Instrument |
| 2026 | iOS 27 | `@State` macro (lazy, once-per-lifetime init, back to iOS 17), `ContentBuilder`, Document API, toolbar minimize/priority, reorderable containers, resizable iPhone apps, AsyncImage caching |

Note: iOS jumped from 18 to 26 in 2025 (year-based numbering).

## How to handle "is this API available?"

1. Check this table and the reference files.
2. If the API is newer than your knowledge or you are not certain of a signature, say
   so plainly and give the student the documentation URL pattern:
   `https://developer.apple.com/documentation/swiftui/<symbol>` — the page shows the
   availability badges (e.g. "iOS 17.0+").
3. Suggest they confirm with Xcode's Quick Help (Option-click) or by compiling.
