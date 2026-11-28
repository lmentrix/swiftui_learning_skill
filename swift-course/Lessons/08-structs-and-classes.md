# 08 · Structs, classes, properties and initializers

**Exercises:** `Sources/Exercises/Chapter08_StructsAndClasses.swift` · **Check:** `swift test --filter Chapter08`

## Why
You model your app's world with your own types. Choosing between a **struct**
(value) and a **class** (reference) is the single most important design
decision in Swift, and it's exactly why SwiftUI views are structs while shared
models are classes.

## Mental model

```
struct (value type)                  class (reference type)
var a = Point(x: 1)                  let a = Account()
var b = a      → b is a COPY          let b = a     → b is the SAME object
b.x = 9        → a.x is still 1       b.deposit(9)  → a sees the change
```

Default to `struct`. Use a `class` when you need **shared identity** (one
object that several parts of the app observe and change), inheritance, or
`deinit`.

## The essentials

```swift
struct Rectangle {
    var width: Double                       // stored properties
    var height: Double
    var area: Double { width * height }     // computed (read-only)

    mutating func double() {                // changes self → mutating
        width *= 2; height *= 2
    }
}
var r = Rectangle(width: 2, height: 3)     // memberwise init for free
r.double()

let fixed = Rectangle(width: 1, height: 1)
// fixed.double()                           // ❌ `let` struct can't change

struct Temperature {
    var celsius: Double
    var fahrenheit: Double {               // computed get + set
        get { celsius * 9 / 5 + 32 }
        set { celsius = (newValue - 32) * 5 / 9 }
    }
}

final class Account {                       // final: can't be subclassed
    let owner: String
    private(set) var balance = 0 {          // readable outside, settable inside
        didSet { print("balance changed from \(oldValue)") }  // observer
    }
    lazy var statement = makeStatement()    // computed on first use

    init(owner: String) { self.owner = owner }   // classes need an init
    func deposit(_ amount: Int) { balance += amount }   // no `mutating`
    private func makeStatement() -> String { "Statement for \(owner)" }
    deinit { print("\(owner)'s account freed") }
}

// Inheritance (classes only)
class Animal {
    func sound() -> String { "..." }
}
final class Dog: Animal {
    override func sound() -> String { "Woof" }
}
let animals: [Animal] = [Dog(), Animal()]
animals.map { $0.sound() }                  // ["Woof", "..."]: polymorphism

// Failable initializer
struct Percentage {
    let value: Int
    init?(_ value: Int) {
        guard (0...100).contains(value) else { return nil }
        self.value = value
    }
}

// static members belong to the type, not an instance
struct Theme { static let cornerRadius = 12.0 }
```

**Access control** in one line: `private` (this type, this file), `fileprivate`,
`internal` (default: this module), `public` / `open` (other modules).
`private(set)` makes only the setter private.

## Predict
`let account = Account(owner: "Ada")`, then `account.deposit(5)`. Does this
compile even though `account` is a `let`? Why?

## Common mistakes
- Making everything a class "to be safe". You lose value semantics and invite shared-state bugs.
- Forgetting `mutating` on struct methods that change properties.
- Expecting `didSet` to fire inside `init`. It doesn't.

## Exercises
Computed properties and `mutating`, a get/set property, a bank account with
`private(set)` and `didSet`, overriding in subclasses, a failable initializer.
★ 1–2 · ★★ 3–4 · ★★★ 5

## Check yourself
1. Why are SwiftUI views structs?
2. What does `private(set)` allow?
3. Why don't class methods need `mutating`?

<details><summary>Answers</summary>

1. They're cheap, short-lived descriptions of UI. Copying them is fine and
   avoids shared mutable state.
2. Anyone can read the property; only the type itself can change it.
3. A class instance is a reference. Changing its properties doesn't change the
   reference itself.
4. (Predict) Yes. `let` fixes *which object* `account` refers to, not the
   object's contents.
</details>

**Read more:** The Swift Programming Language: "Structures and Classes", "Properties",
"Methods", "Initialization", "Inheritance", "Access Control".
