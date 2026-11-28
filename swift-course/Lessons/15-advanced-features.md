# 15 · Advanced features SwiftUI is built on

**Exercises:** `Sources/Exercises/Chapter15_AdvancedFeatures.swift` · **Check:** `swift test --filter Chapter15`

## Why
SwiftUI looks like a special language, but it's ordinary Swift using a few
advanced features: **property wrappers** (`@State`), **result builders**
(`VStack { … }`), **key paths** (`\.id`), **macros** (`@Observable`,
`#Preview`), plus subscripts and operators. Build small versions yourself and
SwiftUI stops being magic.

## Mental model
| Feature | What it does | In SwiftUI |
|---|---|---|
| Property wrapper | a type that controls how a property is stored; `$x` reaches its projected value | `@State`, `@Binding`, `@AppStorage`, `@Environment` |
| Result builder | turns a list of statements into one combined value | `@ViewBuilder` (`ContentBuilder` in the 2027 SDK), every `{ }` of views |
| Key path | a reference to a property itself, not its value | `ForEach(items, id: \.id)`, `@Query(sort: \.date)` |
| Macro | code generated at compile time | `@Observable`, `@Model`, `#Preview`, `@Entry` |
| Subscript | `thing[...]` syntax on your own types | `dictionary[key]`, `array[safe:]` |

## The essentials

```swift
import Foundation   // for trimmingCharacters

// Property wrapper
@propertyWrapper
struct Trimmed {
    private var value = ""
    var wrappedValue: String {
        get { value }
        set { value = newValue.trimmingCharacters(in: .whitespaces) }
    }
    init(wrappedValue: String) { self.wrappedValue = wrappedValue }
}
struct SignUp { @Trimmed var username = "" }

// Result builder
@resultBuilder
enum SentenceBuilder {
    static func buildBlock(_ words: String...) -> String { words.joined(separator: " ") }
}
func sentence(@SentenceBuilder _ make: () -> String) -> String { make() }
let text = sentence {
    "Swift"
    "is"
    "fun"
}                                              // "Swift is fun"
// Add buildOptional / buildEither / buildArray to support if, if-else and for.

// Key paths
struct Song { var title: String; var plays: Int }
let songs = [Song(title: "B", plays: 3), Song(title: "A", plays: 9)]
let titleKey = \Song.title
songs[0][keyPath: titleKey]                    // "B"
songs.map(\.title)                             // key paths work as functions
songs.sorted { $0[keyPath: \.plays] > $1[keyPath: \.plays] }

// Subscripts
struct Board {
    private var cells = Array(repeating: ".", count: 9)
    subscript(row: Int, column: Int) -> String {
        get { cells[row * 3 + column] }
        set { cells[row * 3 + column] = newValue }
    }
}
var board = Board()
board[1, 1] = "X"

// Operators
struct Money: Equatable { var cents: Int }
extension Money {
    static func + (a: Money, b: Money) -> Money { Money(cents: a.cents + b.cents) }
}
infix operator ±: AdditionPrecedence           // custom operator
func ± (value: Double, delta: Double) -> ClosedRange<Double> { (value - delta)...(value + delta) }
let range = 10 ± 0.5

// Macros: you use them far more often than you write them.
// In Xcode, right-click @Observable → "Expand Macro" to see the generated code.
```

## Predict
`songs.map(\.plays).reduce(0, +)`. What does it return?

## Common mistakes
- Custom operators nobody can read. Use them sparingly, for genuinely mathematical ideas.
- Forgetting the result-builder methods for `if`/`for`. The compiler says
  "closure containing control flow statement cannot be used with result builder".
- Writing a property wrapper when a computed property would do.

## Exercises
A `@Clamped` property wrapper, a list result builder supporting `if`/`else`/`for`,
generic key-path sorting and plucking, a 2-D matrix subscript, and vector
operators including a custom dot product. ★ 4 · ★★ 1, 3, 5 · ★★★ 2

## Check yourself
1. What does `$` give you on a property wrapper?
2. Which result-builder method does an `if` without `else` need?
3. Why does `ForEach(items, id: \.name)` take a key path and not a string?

<details><summary>Answers</summary>

1. Its `projectedValue` (for `@State` that's a `Binding`).
2. `buildOptional`.
3. Key paths are type-checked: a typo or a wrong type fails at compile time.
4. (Predict) `12`.
</details>

**Read more:** The Swift Programming Language: "Properties → Property Wrappers",
"Advanced Operators", "Subscripts", "Macros", "Attributes → resultBuilder".
