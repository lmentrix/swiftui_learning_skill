# 10 · Protocols and extensions

**Exercises:** `Sources/Exercises/Chapter10_Protocols.swift` · **Check:** `swift test --filter Chapter10`

## Why
A protocol is a promise: "any type that conforms can do these things". Swift is
built around them. `View`, `Identifiable`, `Codable`, `Equatable` and
`Comparable` are all protocols. Extensions then add abilities to any type,
including ones you didn't write.

## Mental model
```
protocol = a list of requirements          extension = extra abilities
     ▲          ▲          ▲                       added to a type
  struct     class       enum                  (or to every conformer)
 conforms   conforms   conforms
```
Protocols describe *what* a type can do. Unlike class inheritance, any type
(struct, enum or class) can conform to many protocols.

## The essentials

```swift
protocol Greetable {
    var name: String { get }                   // requirement
    func greeting() -> String
}

extension Greetable {                           // default implementation
    func greeting() -> String { "Hello, \(name)!" }
}

struct Friend: Greetable { let name: String }   // gets greeting() for free
Friend(name: "Ada").greeting()

// Standard-library protocols you'll use constantly
struct Score: Comparable, CustomStringConvertible, Hashable {
    let points: Int
    static func < (lhs: Score, rhs: Score) -> Bool { lhs.points < rhs.points }
    var description: String { "\(points) pts" }   // used by print and "\(score)"
}
// Equatable and Hashable are synthesized automatically when all properties conform.

// Extending types you don't own
extension Double {
    var celsiusToFahrenheit: Double { self * 9 / 5 + 32 }
}
21.0.celsiusToFahrenheit

// Constrained extensions: only for some elements
extension Array where Element == String {
    var longest: String? { self.max { $0.count < $1.count } }
}

// Protocol composition
protocol Named { var name: String { get } }
protocol Aged { var age: Int { get } }
func describe(_ person: some Named & Aged) -> String { "\(person.name), \(person.age)" }
```

**Key SwiftUI protocols:** `View` (has a `body`), `Identifiable` (has a stable
`id`, needed by `ForEach` and `List`), `Hashable` (needed by
`NavigationLink(value:)`), `Codable` (JSON), `Sendable` (safe across threads).

## Predict
`struct P: Equatable { var x: Int; var y: Int }`. Does `P(x: 1, y: 2) == P(x: 1, y: 2)`
compile without you writing `==`?

## Common mistakes
- Huge "god protocols". Keep them small (one responsibility) and compose them.
- Writing `==` and `hash(into:)` by hand when the compiler would synthesize them.
- Adding stored properties in an extension. Not allowed; use computed properties.

## Exercises
Default implementations, conforming a struct, `Comparable` + `CustomStringConvertible`
+ a failable init, extending `Int`, a constrained `Array` extension, a safe
subscript, composition, synthesized `Hashable`. ★ 1–2, 8 · ★★ 4–7 · ★★★ 3

## Check yourself
1. What's the difference between a protocol and a superclass?
2. What does a default implementation in a protocol extension give you?
3. Which protocol does `ForEach` require of its elements (or of an `id:` key path)?

<details><summary>Answers</summary>

1. Any type can adopt many protocols, value types included; a class has a single
   superclass, and that's for classes only.
2. Conformers get the behaviour for free and may override it.
3. `Identifiable`, or a key path to a `Hashable` id.
4. (Predict) Yes, `Equatable` is synthesized.
</details>

**Read more:** The Swift Programming Language: "Protocols", "Extensions".
