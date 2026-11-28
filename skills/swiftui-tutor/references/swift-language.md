# Swift for SwiftUI Developers

The Swift that SwiftUI depends on, in teaching order. Every snippet is valid Swift 6.
Pure-Swift snippets here can be run in a playground or with `swift file.swift`.

## Contents
1. Values, types, optionals
2. Collections and higher-order functions
3. Control flow and pattern matching
4. Functions and closures
5. Structs, classes, value semantics
6. Enums
7. Protocols and extensions
8. Generics, `some` and `any`
9. Errors
10. Concurrency essentials
11. Features SwiftUI is built on

---

## 1. Values, types, optionals

```swift
let name = "Ada"            // constant, inferred String
var score = 0               // variable, Int
let pi: Double = 3.14159    // explicit type
print("\(name) scored \(score)")

var nickname: String? = nil // optional: a value OR nothing
if let nickname {           // shorthand unwrap (Swift 5.7+)
    print(nickname)
}
let display = nickname ?? name        // default
let count = nickname?.count           // optional chaining → Int?

func greet(_ name: String?) {
    guard let name else { return }    // early exit keeps the happy path unindented
    print("Hello, \(name)")
}
```

Teach: an optional is an enum (`.some(value)` / `.none`). `!` crashes on `nil`; use it
only where `nil` is a programmer error and you would want the crash.

## 2. Collections and higher-order functions

```swift
let scores = [72, 95, 88, 61]
let passed = scores.filter { $0 >= 70 }          // [72, 95, 88]
let curved = scores.map { min($0 + 5, 100) }     // [77, 100, 93, 66]
let total  = scores.reduce(0, +)                 // 316
let best   = scores.max()                        // Optional(95)
let sorted = scores.sorted(by: >)

var ages: [String: Int] = ["Ada": 36, "Alan": 41]
ages["Grace"] = 85
for (person, age) in ages.sorted(by: { $0.key < $1.key }) {
    print(person, age)
}
let unique: Set = ["swift", "ui", "swift"]       // 2 elements
```

## 3. Control flow and pattern matching

```swift
func grade(for score: Int) -> String {
    switch score {
    case 90...100: "A"
    case 80..<90:  "B"
    case 70..<80:  "C"
    default:       "F"
    }
}   // switch as an expression (Swift 5.9+), so no `return` needed

let point = (x: 0, y: 3)
switch point {
case (0, 0):          print("origin")
case (0, let y):      print("on y-axis at \(y)")
case let (x, y) where x == y: print("diagonal")
default:              print("elsewhere")
}
```

`switch` must be exhaustive, which is what makes enums a great way to model UI state.

## 4. Functions and closures

```swift
func move(from start: Int, by step: Int = 1) -> Int { start + step }
move(from: 3)            // argument labels read like English
move(from: 3, by: 2)

func increment(_ value: inout Int) { value += 1 }
var n = 1; increment(&n)

// Closures are functions without names. SwiftUI uses them everywhere:
// Button("Save") { save() } — the trailing closure is the action.
let doubled = [1, 2, 3].map { number in number * 2 }

final class Downloader {
    var onFinish: (() -> Void)?
    func start(completion: @escaping (Data) -> Void) { /* stored, so @escaping */ }
}
```

Capture lists (`[weak self]`) matter for escaping closures held by a class that the
closure also references. In SwiftUI views (structs) there is no `self` cycle to break.

## 5. Structs, classes, value semantics

```swift
struct Point { var x = 0, y = 0
    mutating func shift() { x += 1 }   // mutating: changes self
}
var a = Point(); var b = a
b.x = 10            // a.x is still 0 — structs are copied

final class Counter { var value = 0 }
let c1 = Counter(); let c2 = c1
c2.value = 10       // c1.value is 10 — both names refer to one object
```

Why this matters for SwiftUI: views are structs (cheap, disposable descriptions);
shared, long-lived, identity-bearing state lives in classes (`@Observable`) or in
SwiftData models. Default to `struct`; reach for `class` when you need shared identity.

## 6. Enums

```swift
enum LoadState<Value> {
    case idle
    case loading
    case loaded(Value)
    case failed(Error)
}

enum Direction: String, CaseIterable, Identifiable {
    case north, south, east, west
    var id: Self { self }
    var symbol: String {
        switch self {
        case .north: "arrow.up"
        case .south: "arrow.down"
        case .east:  "arrow.right"
        case .west:  "arrow.left"
        }
    }
}
```

A `LoadState` enum makes impossible states impossible (you cannot be loading and
failed at once) — compare with three separate `Bool`s.

## 7. Protocols and extensions

```swift
protocol Describable { var summary: String { get } }

struct Book: Identifiable, Hashable, Codable {
    let id: UUID
    var title: String
    var pages: Int
}

extension Book: Describable {
    var summary: String { "\(title), \(pages) pages" }
}

extension Collection where Element == Book {
    var totalPages: Int { reduce(0) { $0 + $1.pages } }
}
```

Protocols to know cold: `Identifiable` (for `ForEach`/`List`), `Hashable` (for
`NavigationLink(value:)`, `Set`, `\.self` ids), `Equatable`, `Comparable`, `Codable`
(JSON), `Sendable` (safe to share across concurrency domains), `View`.

## 8. Generics, `some` and `any`

```swift
struct Stack<Element> {
    private var items: [Element] = []
    mutating func push(_ item: Element) { items.append(item) }
    mutating func pop() -> Element? { items.popLast() }
}

func largest<T: Comparable>(_ values: [T]) -> T? { values.max() }

// `some View`: "one specific concrete type that conforms to View; the compiler
// knows it, the caller doesn't need to." Fast, statically typed.
// `any Shape`: "a box that can hold any conforming type, chosen at runtime."
let shapes: [any Shape] = [Circle(), Rectangle()]   // needs import SwiftUI
```

Teach why `body` returns `some View`: its real type is a huge nested generic
(`VStack<TupleView<(Text, Button<Text>)>>`), which the compiler tracks for you.

## 9. Errors

```swift
enum NetworkError: Error { case badStatus(Int), decoding }

func parse(_ data: Data) throws(NetworkError) -> [Book] {   // typed throws (Swift 6)
    do { return try JSONDecoder().decode([Book].self, from: data) }
    catch { throw .decoding }
}

do {
    let books = try parse(Data())
    print(books.count)
} catch .badStatus(let code) {
    print("HTTP \(code)")
} catch {
    print("Failed: \(error)")
}
let maybe = try? parse(Data())   // nil on failure
```

Untyped `throws` is still the norm for app code; typed throws is useful inside a
module where the error set is closed.

## 10. Concurrency essentials

```swift
func fetchTitle() async throws -> String {
    let url = URL(string: "https://example.com")!
    let (data, _) = try await URLSession.shared.data(from: url)
    return String(decoding: data.prefix(60), as: UTF8.self)
}

actor ScoreBoard {                    // serialises access to its state
    private var scores: [String: Int] = [:]
    func add(_ points: Int, to player: String) { scores[player, default: 0] += points }
    func score(for player: String) -> Int { scores[player] ?? 0 }
}

// Run several things at once:
func loadBoth() async throws -> (String, String) {
    async let a = fetchTitle()
    async let b = fetchTitle()
    return try await (a, b)
}
```

Key ideas for students:
- `await` marks a suspension point; the function may pause there and resume later.
- `@MainActor` means "runs on the main thread" — all UI work must be there.
- `Sendable` types can cross between actors safely; Swift 6 checks this at compile time.
- Swift 6.2 / Xcode 26 "approachable concurrency": new app targets default to
  `MainActor` isolation, and `nonisolated async` functions run on the caller's actor
  unless marked `@concurrent`, which explicitly moves work off the main actor. Check
  the project's build settings ("Default Actor Isolation", "Approachable Concurrency")
  before explaining a warning — behaviour depends on them.

## 11. Features SwiftUI is built on

| Feature | Where you see it | One-line explanation |
|---|---|---|
| Result builders | `body`, `VStack { }` | turns a list of expressions into one value (`@ViewBuilder`; `ContentBuilder` in the 2027 SDK) |
| Property wrappers | `@State`, `@Binding`, `@Environment`, `@AppStorage` | a type that manages a property's storage; `$x` is its projected value |
| Macros | `@Observable`, `@Model`, `#Preview`, `#Predicate`, `@Entry` | compile-time code generation; right-click → Expand Macro to see the output |
| Key paths | `\.name`, `id: \.id`, `sort: \Book.title` | a reference to a property, not its value |
| Trailing closures | `Button("Go") { }` | the last closure argument goes outside the parentheses |
| Opaque types | `some View` | hides a concrete type while keeping it static |
| Implicit member expressions | `.padding()`, `.blue`, `.headline` | type is inferred, so the leading type name is dropped |

Exercise ★★★: expand the `@Observable` macro in Xcode and explain each generated
member to a classmate.
