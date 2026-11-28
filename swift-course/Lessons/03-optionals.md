# 03 · Optionals

**Exercises:** `Sources/Exercises/Chapter03_Optionals.swift` · **Check:** `swift test --filter Chapter03`

## Why
"No value" is a normal situation: a user without a nickname, text that isn't a
number, a search with no result. Many languages let *any* value secretly be
null and crash later. Swift makes "might be missing" part of the type, so the
compiler makes you handle it.

## Mental model
`Int?` is shorthand for an enum with two cases:

```
Optional<Int>
├── .some(42)   a value is inside the box
└── .none       the box is empty (written nil)
```

You can't use the box as if it were the value. You have to *unwrap* it first.

## The essentials

```swift
var nickname: String? = nil
let age = Int("42")              // Int? because "abc" wouldn't convert

// 1. if let: unwrap for a block
if let age {
    print("Next year: \(age + 1)")
}

// 2. guard let: unwrap or leave early (keeps the happy path unindented)
func greet(_ name: String?) -> String {
    guard let name, !name.isEmpty else { return "Hello, stranger" }
    return "Hello, \(name)"
}

// 3. ?? : supply a default
let shown = nickname ?? "Anonymous"

// 4. Optional chaining: stops at the first nil, result is optional
let initial = nickname?.first?.uppercased()     // String?

// 5. map on an optional: transform only if present
let doubled = age.map { $0 * 2 }                // Int?

// 6. compactMap: drop the nils from a collection
["1", "x", "3"].compactMap { Int($0) }          // [1, 3]

// 7. Force unwrap: crash if nil. Use only when nil is a programmer error.
let url = URL(string: "https://swift.org")!     // a literal you know is valid
```

## Predict
`let text: String? = "Swift"`. What is the type of `text?.count`? What does
`text?.count ?? 0` give when `text` is `nil`?

## Common mistakes
- Sprinkling `!` to silence the compiler. Each `!` is a possible crash; prefer
  `guard let` or `??`.
- Nesting `if let` five levels deep. Use one `guard let a, let b, let c else { ... }`.
- Confusing `nil` with "empty". `""` and `[]` are real values, so decide which
  one your API means.

## Exercises
Parsing an age, nil-coalescing, finding a word, `compactMap`, optional chaining
through a contact's address, safe division, all-or-nothing unwrapping.
★ 1–2 · ★★ 3–6 · ★★★ 7

## Check yourself
1. What is `Int?` really?
2. When would you choose `guard let` over `if let`?
3. Why is `URL(string:)` failable?

<details><summary>Answers</summary>

1. `Optional<Int>`, an enum with `.some(Int)` and `.none`.
2. When the rest of the function needs the value and there's nothing useful to
   do without it.
3. Not every string is a valid URL; the initializer returns nil instead of crashing.
4. (Predict) `Int?`; `0`.
</details>

**Read more:** The Swift Programming Language: "The Basics → Optionals", "Optional Chaining".
