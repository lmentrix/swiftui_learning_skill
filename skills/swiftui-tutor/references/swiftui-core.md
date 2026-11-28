# SwiftUI Core: Views, Layout, State, Navigation

Levels 2–3. All examples target iOS 17+ unless marked.

## Contents
1. The mental model
2. Views and modifiers
3. Layout
4. Lists, ForEach and identity
5. State and data flow (decision table)
6. Navigation and presentation
7. Forms, focus, input
8. Persistence of small values
9. Legacy → modern mapping

---

## 1. The mental model

```
   State (source of truth)  ──►  body (pure function)  ──►  View description
        ▲                                                         │
        └──────── user events / async results mutate state ◄──────┘
```

- A `View` is a lightweight struct that *describes* UI. SwiftUI creates and throws
  them away constantly; that is cheap and expected.
- The UI is a function of state. To change what is on screen, change state —
  never "reach in" to a view.
- SwiftUI tracks which state each `body` read, and re-evaluates only those bodies
  when that state changes.
- Each view has an **identity** (its position in the tree, or an explicit `id`). Its
  `@State` lives as long as that identity does.

## 2. Views and modifiers

```swift
import SwiftUI

struct GreetingCard: View {
    let name: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Welcome", systemImage: "hand.wave.fill")
                .font(.headline)
                .foregroundStyle(.tint)
            Text("Hello, \(name)!")
                .font(.largeTitle.bold())
            Text("You have 3 new lessons.")
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.quaternary, in: .rect(cornerRadius: 16))
        .padding()
    }
}

#Preview { GreetingCard(name: "Ada") }
```

Modifier order matters: each modifier wraps the view in a new view.
`.padding().background(.blue)` colours the padded area; `.background(.blue).padding()`
colours only the content and adds clear space outside.

Custom modifier, the reusable way:

```swift
struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(.background.secondary, in: .rect(cornerRadius: 12))
    }
}
extension View { func cardStyle() -> some View { modifier(CardStyle()) } }
```

Views that take content use `@ViewBuilder`:

```swift
struct Titled<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading) {
            Text(title).font(.title2.bold())
            content
        }
    }
}
```

## 3. Layout

The three-step negotiation:
1. Parent **proposes** a size to the child.
2. Child **chooses** its own size (it may ignore the proposal; `Text` wants to fit its
   string, `Color` takes everything, `Image` is its pixel size until `.resizable()`).
3. Parent **places** the child in its coordinate space.

Tools, from most to least common:

| Need | Use |
|---|---|
| Arrange in a line | `HStack`, `VStack`, `ZStack`, `Spacer`, `alignment:`, `spacing:` |
| Fill available width | `.frame(maxWidth: .infinity, alignment: .leading)` |
| 2-D table | `Grid` / `GridRow` (non-lazy, aligns columns) |
| Many items in a grid | `LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))])` |
| Scrolling | `ScrollView` + `LazyVStack` for long content |
| Pick a layout that fits | `ViewThatFits { wide; narrow }` |
| Size relative to container | `.containerRelativeFrame(.horizontal) { w, _ in w * 0.8 }` |
| Switch layouts with animation | `AnyLayout(HStackLayout())` / `AnyLayout(VStackLayout())` |
| Read a size | `.onGeometryChange(for: CGFloat.self) { $0.size.width } action: { width = $0 }` |
| Last resort | `GeometryReader` (it takes all space offered; overuse breaks layouts) |

Paging carousel (iOS 17+):

```swift
ScrollView(.horizontal) {
    LazyHStack(spacing: 12) {
        ForEach(0..<10) { i in
            RoundedRectangle(cornerRadius: 20)
                .fill(.blue.gradient)
                .overlay(Text("\(i)").font(.largeTitle).foregroundStyle(.white))
                .containerRelativeFrame(.horizontal, count: 1, spacing: 12)
        }
    }
    .scrollTargetLayout()
}
.scrollTargetBehavior(.viewAligned)
.contentMargins(.horizontal, 24, for: .scrollContent)
```

## 4. Lists, ForEach and identity

Name the model `TodoItem`, not `Task` — `Task` clashes with Swift concurrency's `Task`.

```swift
struct TodoItem: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var isDone = false
}

struct TodoList: View {
    @State private var items = [TodoItem(title: "Learn @State"),
                                TodoItem(title: "Learn @Binding")]

    var body: some View {
        List {
            ForEach($items) { $item in          // binding to each element
                Toggle(item.title, isOn: $item.isDone)
            }
            .onDelete { items.remove(atOffsets: $0) }
            .onMove { items.move(fromOffsets: $0, toOffset: $1) }
        }
        .toolbar { EditButton() }
    }
}

#Preview { NavigationStack { TodoList() } }
```

Identity rules: `ForEach` needs a stable, unique id per element. Use `Identifiable`
with a stored `id`. `id: \.self` only for immutable, unique values (e.g. a list of
distinct enum cases). Never use the array index for mutable lists — deletes and moves
will animate wrongly and state will attach to the wrong row. Never generate the id in
a computed property (`var id: UUID { UUID() }`) — it changes on every read.

## 5. State and data flow

### Decision table

| Situation | Tool |
|---|---|
| Simple value owned by this view (toggle, text field text, selection) | `@State private var` |
| Child needs to read **and write** a parent's value | `@Binding var` (pass `$value`) |
| Child only reads | plain `let` property |
| Reference-type model with shared, longer-lived state | `@Observable final class`, owned with `@State` |
| Child needs bindings into an `@Observable` model it was given | `@Bindable var model` (or `@Bindable var model = model` inside `body`) |
| Dependency many views need (store, settings, services) | `.environment(model)` + `@Environment(Model.self) private var model` |
| System values (color scheme, dismiss, locale, size class) | `@Environment(\.keyPath)` |
| Custom environment value | `extension EnvironmentValues { @Entry var x: T = default }` |
| Persistent small preference | `@AppStorage("key")` |
| Persistent structured data | SwiftData `@Model` + `@Query` (see `app-development.md`) |

### Examples

```swift
@Observable
final class ProfileStore {
    var name = "Ada"
    var bio = ""
    var followerCount = 0
    var isValid: Bool { !name.trimmingCharacters(in: .whitespaces).isEmpty }
}

@main
struct ProfileApp: App {
    @State private var store = ProfileStore()      // the owner: created once
    var body: some Scene {
        WindowGroup {
            ProfileView()
                .environment(store)                  // inject for the subtree
        }
    }
}

struct ProfileView: View {
    @Environment(ProfileStore.self) private var store
    var body: some View {
        NavigationStack {
            VStack {
                Text(store.name).font(.title)        // reading = dependency
                NavigationLink("Edit") { EditProfile(store: store) }
            }
        }
    }
}

struct EditProfile: View {
    @Bindable var store: ProfileStore                // bindings into the model
    var body: some View {
        Form {
            TextField("Name", text: $store.name)
            TextField("Bio", text: $store.bio, axis: .vertical)
        }
    }
}
```

Bindings from an environment object: `@Environment` gives no `$`, so write
`@Bindable var store = store` as the first line inside `body`.

Key facts to teach precisely:
- `@Observable` tracks *properties read in `body`*, not the whole object. A view that
  reads only `name` will not re-render when `followerCount` changes. This is a big
  win over `ObservableObject`, which invalidated on any `@Published` change.
- `@State` with a class: the class instance is kept for the view's lifetime. Before
  the 2027 SDK the initial-value expression could run again on parent re-renders
  (the extra instance was discarded); with `@State` as a macro (iOS 27 SDK, back-
  deployed to iOS 17) it is initialized once. Either way, don't put side effects in
  a model's `init`.
- Never initialise `@State` from a parent's value expecting it to stay in sync — it
  copies once. If it must follow the parent, use `@Binding` or a plain `let`.

## 6. Navigation and presentation

### Value-based NavigationStack

```swift
struct Recipe: Identifiable, Hashable { let id = UUID(); var name: String }

struct RecipesView: View {
    @State private var path: [Recipe] = []
    let recipes = [Recipe(name: "Pasta"), Recipe(name: "Curry")]

    var body: some View {
        NavigationStack(path: $path) {
            List(recipes) { recipe in
                NavigationLink(recipe.name, value: recipe)
            }
            .navigationTitle("Recipes")
            .navigationDestination(for: Recipe.self) { recipe in
                Text(recipe.name).font(.largeTitle)
            }
            .toolbar {
                Button("Random") { path.append(recipes.randomElement()!) }
            }
        }
    }
}
```

Use `NavigationPath` when the stack holds several different value types. Put
`navigationDestination` on a view *inside* the stack, not inside a lazy container
like `List` rows.

### Split view and tabs

```swift
NavigationSplitView {
    List(folders, selection: $selectedFolder) { Text($0.name).tag($0) }
} detail: {
    if let selectedFolder { FolderDetail(folder: selectedFolder) }
    else { ContentUnavailableView("Pick a folder", systemImage: "folder") }
}

TabView {                                  // Tab API: iOS 18+
    Tab("Home", systemImage: "house") { HomeView() }
    Tab("Settings", systemImage: "gear") { SettingsView() }
    Tab(role: .search) { SearchView() }    // iOS 26: separated search tab
}
```

### Modals

```swift
@State private var editing: Recipe?
@State private var showDeleteConfirm = false

.sheet(item: $editing) { recipe in EditRecipe(recipe: recipe) }   // item-driven
.alert("Delete recipe?", isPresented: $showDeleteConfirm) {
    Button("Delete", role: .destructive) { delete() }
    Button("Cancel", role: .cancel) { }
}
```

Inside the presented view: `@Environment(\.dismiss) private var dismiss` then
`dismiss()`. Prefer `sheet(item:)` over `isPresented` + a separate optional — one
source of truth. Sheet sizing: `.presentationDetents([.medium, .large])`.

## 7. Forms, focus, input

```swift
struct SignUp: View {
    enum Field { case email, password }
    @State private var email = ""
    @State private var password = ""
    @FocusState private var focus: Field?

    var body: some View {
        Form {
            TextField("Email", text: $email)
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .focused($focus, equals: .email)
                .submitLabel(.next)
                .onSubmit { focus = .password }
            SecureField("Password", text: $password)
                .focused($focus, equals: .password)
            Button("Create account") { }
                .disabled(!email.contains("@") || password.count < 8)
        }
        .onAppear { focus = .email }
    }
}
```

`onChange` (iOS 17 form): `.onChange(of: query) { oldValue, newValue in ... }` or
`.onChange(of: query) { ... }` with no parameters. Search: `.searchable(text: $query)`.

## 8. Persistence of small values

```swift
@AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
@SceneStorage("selectedTab") private var selectedTab = 0   // per-window restoration
@Environment(\.scenePhase) private var scenePhase           // .active/.inactive/.background
```

`@AppStorage` is `UserDefaults` — for preferences only, never for secrets (use the
Keychain) or large data (use SwiftData or files).

## 9. Legacy → modern mapping

Students will meet old tutorials. Teach the translation:

| Older (still compiles) | Modern | Since |
|---|---|---|
| `class M: ObservableObject` + `@Published` | `@Observable final class M` | iOS 17 |
| `@StateObject var m = M()` | `@State private var m = M()` | iOS 17 |
| `@ObservedObject var m` | plain `var m` (or `@Bindable` for bindings) | iOS 17 |
| `@EnvironmentObject var m: M` + `.environmentObject(m)` | `@Environment(M.self) var m` + `.environment(m)` | iOS 17 |
| `NavigationView` | `NavigationStack` / `NavigationSplitView` | iOS 16 |
| `NavigationLink(destination:isActive:)` | `NavigationLink(value:)` + `navigationDestination` | iOS 16 |
| `.onChange(of:) { newValue in }` | `.onChange(of:) { old, new in }` | iOS 17 |
| `PreviewProvider` struct | `#Preview { }` | Xcode 15 |
| `.foregroundColor(_:)` | `.foregroundStyle(_:)` | iOS 15/17 |
| `.cornerRadius(_:)` | `.clipShape(.rect(cornerRadius:))` | iOS 17 |
| `onAppear { Task { await load() } }` | `.task { await load() }` (auto-cancelled) | iOS 15 |
| `EnvironmentKey` boilerplate | `@Entry` in `EnvironmentValues` | Xcode 16 |
| `.tabItem { }` on child views | `Tab("…", systemImage:) { }` | iOS 18 |
| Core Data + `@FetchRequest` | SwiftData + `@Query` (Core Data still fine for existing apps) | iOS 17 |
| XCTest only | Swift Testing (`@Test`, `#expect`) + XCTest for UI tests | Xcode 16 |
| `@ViewBuilder` | `@ViewBuilder` still works; builders unify as `ContentBuilder` | 2027 SDK |
