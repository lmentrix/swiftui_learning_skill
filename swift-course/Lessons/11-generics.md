# 11 · Generics, `some` and `any`

**Exercises:** `Sources/Exercises/Chapter11_Generics.swift` · **Check:** `swift test --filter Chapter11`

## Why
Generics let you write code once and use it with many types, safely. `Array`,
`Dictionary`, `Optional` and SwiftUI's `VStack` are all generic. Understanding
`some` and `any` explains SwiftUI's most famous line: `var body: some View`.

## Mental model
A generic type parameter is a placeholder that gets filled in with a real type
at the call site, and the compiler checks every use.

```
func largest<T: Comparable>(_ xs: [T]) -> T?
largest([3, 9, 2])        → T = Int
largest(["a", "z"])       → T = String
largest([Circle()])       ❌ Circle isn't Comparable
```

`some Protocol` is **one specific type that the compiler knows** (and hides from
the caller). `any Protocol` is **a box that can hold any conforming type**,
decided at runtime.

## The essentials

```swift
// Generic type
struct Box<Content> {
    var content: Content
    func map<New>(_ transform: (Content) -> New) -> Box<New> {
        Box<New>(content: transform(content))
    }
}
Box(content: 2).map { "\($0)" }          // Box<String>

// Constraints
func allEqual<T: Equatable>(_ values: [T]) -> Bool {
    guard let first = values.first else { return true }
    return values.allSatisfy { $0 == first }
}

// where clauses
func printAll<C: Collection>(_ items: C) where C.Element: CustomStringConvertible {
    for item in items { print(item.description) }
}

// Protocols with associated types
protocol Storage {
    associatedtype Item
    mutating func add(_ item: Item)
}

// some vs any
protocol Shape { func area() -> Double }
struct Square: Shape { var side: Double; func area() -> Double { side * side } }
struct Circle: Shape { var r: Double; func area() -> Double { .pi * r * r } }

func makeShape() -> some Shape { Square(side: 2) }      // always a Square, hidden
let mixed: [any Shape] = [Square(side: 1), Circle(r: 1)] // different types, one array
mixed.map { $0.area() }
```

**Why `body` is `some View`:** the real type of a SwiftUI body is something like
`VStack<TupleView<(Text, Button<Text>)>>`. You'd never want to write that out.
`some View` says "the compiler knows it; you don't need to", and keeps
SwiftUI's diffing fast because the type is still static.

## Predict
Can a function declared `-> some Shape` return a `Square` in one branch and a
`Circle` in another?

## Common mistakes
- Using `any` when `some` or a generic would do. `any` adds a runtime box and
  loses type information.
- Over-constraining: only require the protocols you actually use.
- Confusing `T` (one type everywhere in the call) with `any P` (each element can differ).

## Exercises
A generic `Stack`, `largest`, `countOccurrences`, `firstDuplicate` (Hashable),
a two-parameter generic `Pair`, an associated-type protocol with a `where`
clause, existentials vs. opaque types. ★ 1–3 · ★★ 4–5, 7 · ★★★ 6

## Check yourself
1. What does `<T: Comparable>` mean?
2. When do you need `any` instead of `some`?
3. Why does `Dictionary` require its keys to be `Hashable`?

<details><summary>Answers</summary>

1. "T can be any type, as long as it conforms to Comparable."
2. When different concrete types must sit together, for example in one array
   or one property that changes type at runtime.
3. Dictionaries find values by hashing the key.
4. (Predict) No. `some` means one fixed concrete type. Use `any Shape`, or make
   both branches the same type.
</details>

**Read more:** The Swift Programming Language: "Generics", "Opaque and Boxed Protocol Types".
