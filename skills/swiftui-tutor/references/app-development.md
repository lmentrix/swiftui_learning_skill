# Building Real Apps

Level 5: concurrency in the UI, networking, SwiftData, architecture, errors, testing.

## Contents
1. Concurrency in SwiftUI
2. Networking with URLSession + Codable
3. Loading states
4. SwiftData
5. Architecture
6. Error handling
7. Testing
8. Previews with data

---

## 1. Concurrency in SwiftUI

- `View` is `@MainActor`-isolated, so `body`, actions and `.task` closures run on the
  main actor.
- `.task { }` starts when the view appears and is **cancelled when it disappears**.
  `.task(id: query) { }` cancels and restarts when `query` changes — ideal for search.
- `await` inside a main-actor function suspends without blocking the UI. Only CPU-heavy
  synchronous work blocks; move it off the main actor with an actor, a `@concurrent`
  function (Swift 6.2), or `Task.detached` as a last resort.

```swift
struct SearchView: View {
    @State private var query = ""
    @State private var results: [String] = []

    var body: some View {
        List(results, id: \.self) { Text($0) }
            .searchable(text: $query)
            .task(id: query) {
                try? await Task.sleep(for: .milliseconds(300))   // debounce
                guard !Task.isCancelled else { return }
                results = await search(query)
            }
    }

    func search(_ q: String) async -> [String] {
        q.isEmpty ? [] : ["\(q) one", "\(q) two"]
    }
}
```

Heavy work off the main actor (Swift 6.2 / Xcode 26):

```swift
@concurrent
func makeThumbnail(from data: Data) async -> Data {
    // runs on the concurrent pool, not the main actor
    data
}
```

## 2. Networking with URLSession + Codable

```swift
struct Post: Codable, Identifiable, Hashable, Sendable {
    let id: Int
    let title: String
    let body: String
}

protocol PostService: Sendable {
    func fetchPosts() async throws -> [Post]
}

struct LivePostService: PostService {
    func fetchPosts() async throws -> [Post] {
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode([Post].self, from: data)
    }
}
```

Decoder tips: `decoder.keyDecodingStrategy = .convertFromSnakeCase`,
`decoder.dateDecodingStrategy = .iso8601`; `CodingKeys` for renamed fields.
Never put API secrets in the app binary; call your own backend.

## 3. Loading states

```swift
@Observable
final class PostsModel {
    enum State { case idle, loading, loaded([Post]), failed(String) }

    private(set) var state: State = .idle
    private let service: any PostService

    init(service: any PostService = LivePostService()) { self.service = service }

    func load() async {
        state = .loading
        do { state = .loaded(try await service.fetchPosts()) }
        catch { state = .failed(error.localizedDescription) }
    }
}

struct PostsView: View {
    @State private var model = PostsModel()

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Posts")
                .task { if case .idle = model.state { await model.load() } }
                .refreshable { await model.load() }
        }
    }

    @ViewBuilder private var content: some View {
        switch model.state {
        case .idle, .loading:
            ProgressView()
        case .loaded(let posts) where posts.isEmpty:
            ContentUnavailableView("No posts", systemImage: "tray")
        case .loaded(let posts):
            List(posts) { post in
                VStack(alignment: .leading) {
                    Text(post.title).font(.headline)
                    Text(post.body).font(.subheadline).foregroundStyle(.secondary).lineLimit(2)
                }
            }
        case .failed(let message):
            ContentUnavailableView {
                Label("Couldn't load", systemImage: "wifi.exclamationmark")
            } description: { Text(message) } actions: {
                Button("Try again") { Task { await model.load() } }
            }
        }
    }
}
```

Images: `AsyncImage(url:) { image in image.resizable().scaledToFill() } placeholder:
{ ProgressView() }`. From the iOS 27 SDK it honours HTTP cache headers by default.

## 4. SwiftData (iOS 17+)

```swift
import SwiftData
import SwiftUI

@Model
final class Book {
    var title: String
    var author: String
    var addedAt: Date
    var isFinished: Bool = false
    @Relationship(deleteRule: .cascade, inverse: \Note.book) var notes: [Note] = []

    init(title: String, author: String, addedAt: Date = .now) {
        self.title = title; self.author = author; self.addedAt = addedAt
    }
}

@Model
final class Note {
    var text: String
    var book: Book?
    init(text: String) { self.text = text }
}

@main
struct LibraryApp: App {
    var body: some Scene {
        WindowGroup { LibraryView() }
            .modelContainer(for: Book.self)   // related models are discovered
    }
}

struct LibraryView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Book.addedAt, order: .reverse) private var books: [Book]

    var body: some View {
        NavigationStack {
            List {
                ForEach(books) { book in
                    Text(book.title).strikethrough(book.isFinished)
                }
                .onDelete { offsets in
                    for i in offsets { context.delete(books[i]) }
                }
            }
            .toolbar {
                Button("Add", systemImage: "plus") {
                    context.insert(Book(title: "New Book", author: "Unknown"))
                }
            }
        }
    }
}
```

- Filtering: `@Query(filter: #Predicate<Book> { !$0.isFinished }, sort: \Book.title)`.
  Dynamic filters: build the query in an `init` of a child view:
  `_books = Query(filter: #Predicate { $0.title.localizedStandardContains(search) })`.
- Edits to a `@Model` property save automatically (autosave); call
  `try context.save()` when you need it persisted immediately.
- Bindings: `@Bindable var book: Book` then `TextField("Title", text: $book.title)`.
- Schema changes: lightweight changes migrate automatically; for others use
  `VersionedSchema` + `SchemaMigrationPlan`. iCloud sync via CloudKit needs all
  properties optional or defaulted and no unique constraints.
- Background work: a `@ModelActor` actor with its own context; pass
  `PersistentIdentifier`s, not model objects, between actors.

## 5. Architecture

Teach a pragmatic default, then the reasons:

```
Views  ──read/act──►  @Observable models (feature state + logic)  ──►  Services (network, storage)
   ▲                         │                                             (protocols, injected)
   └──── observation ────────┘
```

- **Views** stay thin: layout, bindings, forwarding user intent.
- **Models** (often called view models or stores) hold feature state and logic; they
  are testable without UI.
- **Services** behind protocols make testing and previews easy (inject fakes).
- Inject with initializers or the environment (`.environment(store)`), not singletons.
- With SwiftData, `@Query` in views is idiomatic; don't wrap every query in a view
  model just for pattern purity. Use a model when logic grows.
- Feature folders (`Features/Library/…`) beat type folders (`Views/`, `Models/`) once
  the app has more than a few screens. Extract Swift packages for large apps.

When a student asks "MVVM or not?": MVVM-style observable models are fine and common;
the goal is testable logic and clear ownership, not the acronym. Alternatives they may
meet: The Composable Architecture (TCA, a third-party library), plain MV.

## 6. Error handling

- Map low-level errors to messages users can act on ("You're offline" + Retry).
- Keep errors in state (`.failed(message)`), render with `ContentUnavailableView` or
  an `.alert(isPresented:error:)`.
- Log with `Logger` from `os` (`Logger(subsystem: "com.example.app", category: "net")`).
- Never `try!` in app code except on resources bundled with the app.

## 7. Testing

Swift Testing (Xcode 16+):

```swift
import Testing
@testable import MyApp

struct FakePostService: PostService {
    var result: Result<[Post], Error>
    func fetchPosts() async throws -> [Post] { try result.get() }
}

@MainActor
struct PostsModelTests {
    @Test func loadSuccess() async {
        let posts = [Post(id: 1, title: "Hi", body: "…")]
        let model = PostsModel(service: FakePostService(result: .success(posts)))
        await model.load()
        guard case .loaded(let loaded) = model.state else {
            Issue.record("Expected loaded state"); return
        }
        #expect(loaded == posts)
    }

    @Test func loadFailure() async {
        let model = PostsModel(service: FakePostService(result: .failure(URLError(.notConnectedToInternet))))
        await model.load()
        if case .failed = model.state { } else { Issue.record("Expected failure") }
    }

    @Test(arguments: [0, 1, 99])
    func gradeBoundaries(score: Int) {
        #expect(!grade(for: score).isEmpty)
    }
}
```

- `#expect` records and continues; `try #require(x)` stops the test if it fails/is nil.
- Test SwiftData code with `ModelContainer(for: Book.self, configurations:
  ModelConfiguration(isStoredInMemoryOnly: true))`.
- UI tests still use XCTest/XCUITest; add `.accessibilityIdentifier("addButton")` to
  find elements reliably.
- What to test: model logic, decoding, edge cases, state transitions. Don't unit-test
  that SwiftUI renders a `Text`.

## 8. Previews with data

```swift
#Preview("Loaded") {
    PostsView()
}

#Preview("Library") {
    LibraryView()
        .modelContainer(for: Book.self, inMemory: true)
}

#Preview("Toggle state") {
    @Previewable @State var isOn = true          // iOS 18 / Xcode 16
    Toggle("Wi-Fi", isOn: $isOn).padding()
}
```

For richer sample data use a `PreviewModifier` (Xcode 16) that builds a shared
in-memory container once:

```swift
struct SampleLibrary: PreviewModifier {
    static func makeSharedContext() async throws -> ModelContainer {
        let container = try ModelContainer(for: Book.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        container.mainContext.insert(Book(title: "Dune", author: "Frank Herbert"))
        return container
    }
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}

#Preview(traits: .modifier(SampleLibrary())) { LibraryView() }
```
