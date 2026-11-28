# SwiftUI Curriculum

A 14–16 week syllabus (about 6–10 hours a week), structured like a university course.
Self-paced students can move faster; career-changers usually need the full time on
Levels 1–3. Each level lists objectives, lessons, exercises and a project.

## Contents
- Level 0 — Setup
- Level 1 — The Swift language
- Level 2 — SwiftUI foundations
- Level 3 — Data flow and navigation
- Level 4 — UI design
- Level 5 — Building real apps
- Level 6 — Advanced topics and shipping
- Capstone rubric
- Placement quiz
- Suggested weekly schedule

---

## Level 0 — Setup (week 0)

**Objectives:** install Xcode, create a project, use the canvas, run on a simulator
and a device.

Lessons
1. Installing Xcode from the Mac App Store; what the iOS SDK and simulators are.
2. Anatomy of a new SwiftUI project: the `@main` `App`, `WindowGroup`, `ContentView`,
   assets catalog, `#Preview`.
3. Canvas: live previews, selectable mode, variants (dark mode, Dynamic Type sizes,
   orientation).
4. Running on a simulator and on your own iPhone with a free Apple Account (7-day
   provisioning) vs. the paid Developer Program (needed for TestFlight/App Store).
5. No Mac? Swift Playgrounds on iPad can build SwiftUI apps; pure Swift can be
   learned on any OS with the Swift toolchain from swift.org.

Exercise ★ Change the template to show your name, an SF Symbol and today's date.

---

## Level 1 — The Swift language (weeks 1–3)

**Objectives:** read and write idiomatic Swift; understand the features SwiftUI is
built on. Reference: `swift-language.md`.

Lessons
1. Constants, variables, type inference, basic types, string interpolation.
2. Optionals: `?`, `if let`, `guard let`, `??`, optional chaining; why force-unwrap is
   a code smell.
3. Collections: `Array`, `Dictionary`, `Set`; `map`, `filter`, `reduce`, `sorted`,
   `first(where:)`.
4. Control flow: `if`, `switch` with pattern matching, `for-in`, ranges; `if`/`switch`
   as expressions.
5. Functions: argument labels, default values, `inout`, functions as values.
6. Closures: syntax, trailing closures, capturing, `@escaping`, `[weak self]`.
7. Structs vs. classes: value vs. reference semantics, `mutating`, `let` on each.
8. Enums with associated values; modelling state with enums.
9. Protocols and extensions; protocol-oriented design; `Identifiable`, `Hashable`,
   `Equatable`, `Codable`, `Comparable`.
10. Generics, `some` (opaque types) vs. `any` (existentials).
11. Error handling: `throws`, `do/catch`, `try?`, typed throws, `Result`.
12. Access control, modules, the Swift package layout.
13. A first look at concurrency: `async`/`await`, `Task`, actors, `Sendable`.
14. Language features SwiftUI uses: result builders, property wrappers, key paths,
    macros (`@Observable`, `#Preview`).

Exercises
- ★ Write `func grade(for score: Int) -> String` using `switch` with ranges.
- ★★ Model a deck of cards with `enum Suit`, `enum Rank`, `struct Card`; shuffle and deal.
- ★★ Parse a JSON string of to-dos into `[Todo]` with `Codable`.
- ★★★ Write a generic `Stack<Element>` with `push`, `pop`, `peek` and conformance to
  `Sequence`.

**Project 1 — Memory game model.** A pure-Swift `struct MemoryGame<CardContent:
Equatable>` with `choose(_:)`, matching rules and score, plus a few tests. (This is
the classic model-first exercise; Level 2 puts a UI on it.)

---

## Level 2 — SwiftUI foundations (weeks 4–5)

**Objectives:** build any static or locally interactive screen; understand views as
values and state as the source of truth. Reference: `swiftui-core.md`.

Lessons
1. The declarative model: `View` protocol, `body`, why views are structs, `some View`.
2. Text, Image, SF Symbols, Label, Button, Toggle, Slider, Stepper, TextField, Picker.
3. Modifiers: order matters (`padding().background()` vs. `background().padding()`).
4. Stacks, `Spacer`, alignment, `frame`, `padding`; the layout negotiation
   (parent proposes, child chooses, parent places).
5. `Grid`, `LazyVGrid`/`LazyHGrid`, `ScrollView`, `ViewThatFits`.
6. `List`, `ForEach`, `Section`, identity and `Identifiable`; swipe actions.
7. `@State`: local, view-owned value state.
8. `@Binding`: giving a child write access to a parent's state.
9. Extracting subviews and custom view modifiers; `ViewBuilder` parameters.
10. Shapes, `Path`, gradients, `Canvas` basics.

Exercises
- ★ Build a profile card (image, name, bio, two buttons).
- ★★ A tip calculator with `TextField`, `Picker`, and a computed total.
- ★★ A `RatingView(rating: Binding<Int>)` of tappable stars.
- ★★★ Put a UI on Project 1: a grid of cards that flip and match.

**Project 2 — Single-screen app** of the student's choice (habit counter, unit
converter, flashcards). Must use `@State`, `@Binding`, a list or grid, and two
extracted subviews.

---

## Level 3 — Data flow and navigation (weeks 6–7)

**Objectives:** share state across screens correctly; build multi-screen apps.

Lessons
1. Separating model from view; `@Observable` classes; owning them with `@State`.
2. Passing models: plain property, `@Bindable` for bindings, `@Environment` for
   app-wide dependencies; `.environment(_:)` injection; `@Entry` for custom keys.
3. `NavigationStack`, `NavigationLink(value:)`, `.navigationDestination(for:)`,
   programmatic navigation with a path.
4. `NavigationSplitView` for iPad/Mac sidebars.
5. `TabView` with the `Tab` API (iOS 18+).
6. Modal presentation: `.sheet(item:)`, `.fullScreenCover`, `.alert`,
   `.confirmationDialog`, `.popover`, `.inspector`; `@Environment(\.dismiss)`.
7. Forms and input: `Form`, validation, `@FocusState`, keyboard toolbars.
8. Toolbars, search (`.searchable`), and menus.
9. App lifecycle: `scenePhase`, `@AppStorage`, `@SceneStorage`.

Exercises
- ★ A list → detail app with `NavigationLink(value:)`.
- ★★ An "add item" sheet that edits a draft and saves on confirm, cancels cleanly.
- ★★ Deep link: a button that pushes three screens at once by setting the path.
- ★★★ Same app as a `NavigationSplitView` on iPad and a stack on iPhone.

**Project 3 — Multi-screen app** (recipe book, reading list, workout log): list,
detail, add/edit sheet, search, settings tab, one shared `@Observable` store.

---

## Level 4 — UI design (weeks 8–9)

**Objectives:** design screens that feel native, beautiful and accessible.
Reference: `design.md`.

Lessons
1. Human Interface Guidelines: hierarchy, harmony, consistency; platform conventions.
2. Typography: text styles, Dynamic Type, `fontDesign`, `fontWidth`, line limits.
3. Color: semantic colors, asset-catalog colors, dark mode, tint, contrast.
4. SF Symbols: rendering modes, variable values, symbol effects.
5. Liquid Glass (iOS 26+): what it is for, `glassEffect`, `GlassEffectContainer`,
   glass button styles, what to leave to the system.
6. Animation: implicit vs. explicit, `withAnimation`, springs, transitions,
   `matchedGeometryEffect`, `PhaseAnimator`, `KeyframeAnimator`, navigation zoom.
7. Gestures and haptics: `onTapGesture`, `DragGesture`, `sensoryFeedback`.
8. Accessibility: labels, traits, grouping, rotor, Dynamic Type at AX sizes, Reduce
   Motion, VoiceOver testing.
9. Adaptivity: size classes, `ViewThatFits`, `containerRelativeFrame`, iPad windows
   (and resizable iPhone apps in iOS 27).
10. Localization with String Catalogs.

Exercises
- ★ Make Project 3 look right at the largest accessibility text size.
- ★★ Add a hero transition from list to detail.
- ★★★ Design review: critique a screenshot against the checklist in `design.md`,
  then fix the five worst issues.

**Project 4 — Redesign** of Project 3: a design rationale (one paragraph per screen),
before/after screenshots, full VoiceOver pass, dark mode, iPad layout.

---

## Level 5 — Building real apps (weeks 10–12)

**Objectives:** networking, persistence, architecture and tests. Reference:
`app-development.md`.

Lessons
1. Concurrency in apps: `.task`, `.task(id:)`, cancellation, `MainActor`, actors,
   `@concurrent` for background work (Swift 6.2).
2. Networking with `URLSession` and `Codable`; loading/error/empty states.
3. `AsyncImage` and image caching.
4. SwiftData: `@Model`, `ModelContainer`, `@Query`, `modelContext`, relationships,
   `#Predicate`, sorting; migrations at a high level.
5. Architecture: views + observable models + services; dependency injection through
   the environment; when MVVM helps and when it is ceremony.
6. Error handling and user-facing errors.
7. Testing: Swift Testing (`@Test`, `#expect`, `#require`, parameterized tests),
   testing observable models, UI tests with XCUITest.
8. Previews with sample data and in-memory SwiftData containers.

Exercises
- ★★ Fetch and display a public JSON API with loading, error and retry states.
- ★★ Persist Project 3 with SwiftData.
- ★★★ Write tests for the store with a fake network service injected.

**Project 5 — Networked, persistent app**: remote data + local favourites in
SwiftData, offline-friendly, at least 10 meaningful tests.

---

## Level 6 — Advanced topics and shipping (weeks 13–16)

**Objectives:** go beyond the basics and ship. Reference: `advanced.md`.

Lessons
1. View identity, lifetime and dependencies; why views re-render; the SwiftUI
   Instrument.
2. Performance: lazy containers, cheap `body`, `Equatable` views, avoiding broad
   observation.
3. Custom `Layout`, `AnyLayout`, alignment guides, `onGeometryChange`.
4. Custom animatable shapes, `@Animatable` (iOS 26+), `Canvas`, `TimelineView`,
   Metal shaders (`colorEffect`, `distortionEffect`, `layerEffect`).
5. Widgets with WidgetKit; Live Activities.
6. App Intents: Siri, Shortcuts, Spotlight, interactive widgets and controls.
7. Multiplatform: macOS (`Settings`, `MenuBarExtra`, `commands`), watchOS,
   visionOS (`RealityView`, immersive spaces).
8. UIKit/AppKit interop: `UIViewRepresentable`, `UIHostingController`.
9. On-device AI with the Foundation Models framework (iOS 26+).
10. Shipping: signing, App Store Connect, TestFlight, privacy manifest and nutrition
    labels, review guidelines, analytics and crash reports.

**Capstone** — an original app, shipped to TestFlight, with a short write-up.

---

## Capstone rubric (100 points)

| Area | Points | What earns full marks |
|---|---|---|
| Functionality | 20 | Core features work; no crashes; edge cases (empty, offline, errors) handled |
| Data flow & architecture | 20 | Clear ownership of state; models separate from views; dependencies injected |
| UI & design | 15 | Follows HIG; consistent spacing, type and color; feels native |
| Accessibility & adaptivity | 15 | VoiceOver, Dynamic Type at AX sizes, dark mode, iPad/landscape |
| Code quality | 10 | Idiomatic modern Swift 6; small views; readable names; no warnings |
| Testing | 10 | Meaningful tests of model/business logic; previews for key states |
| Shipping & write-up | 10 | TestFlight build; write-up explains decisions and trade-offs |

Grade bands: 90+ excellent (portfolio-ready), 75–89 good, 60–74 needs revision,
below 60 incomplete. Always list the three highest-value improvements.

---

## Placement quiz

Ask a few, stop early when the level is clear.

1. What is the difference between `let x: Int?` and `let x: Int`? (L1)
2. Struct or class: which is copied on assignment? (L1)
3. What does `$name` mean when `name` is `@State`? (L2)
4. Why might `ForEach(items, id: \.self)` misbehave? (L2)
5. A child view needs to edit a parent's `Bool`. What do you pass? (L2)
6. How does a view get an `@Observable` model created three screens up? (L3)
7. How do you push a screen programmatically in `NavigationStack`? (L3)
8. Why does putting `.task` on a view beat `onAppear { Task { } }`? (L5)
9. What does `@Query` do and where does its data come from? (L5)
10. Why can a view's `body` run many times, and what must it not do? (L6)

Mostly wrong on 1–2 → Level 1. Right on 1–2, wrong on 3–5 → Level 2. Right to 5 →
Level 3. Right to 7 → Level 4/5 depending on goals. Right on 8–10 → Level 6 topics.

---

## Suggested weekly schedule

| Week | Topic |
|---|---|
| 0 | Setup |
| 1–3 | Swift language, Project 1 |
| 4–5 | SwiftUI foundations, Project 2 |
| 6–7 | Data flow & navigation, Project 3 |
| 8–9 | UI design, Project 4 |
| 10–12 | Real apps, Project 5 |
| 13–16 | Advanced + capstone |

Each week: 2 lessons, 3–5 exercises, one quiz at the end, one review of their code.
Spaced review: start each session with two questions from earlier weeks.
