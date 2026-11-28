# 09 · Enums

**Exercises:** `Sources/Exercises/Chapter09_Enums.swift` · **Check:** `swift test --filter Chapter09`

## Why
Enums model "exactly one of these options". With associated values they
describe states precisely: *loading*, *loaded with data*, *failed with a
message*. A whole category of bugs ("loading and failed at the same time")
becomes impossible to write.

## Mental model
An enum is a closed list of cases. A value is always exactly one case, and each
case can carry its own data:

```
enum LoadState<Value>
├── idle
├── loading
├── loaded(Value)          ← carries the data
└── failed(message: String)
```

Compare that with three booleans (`isLoading`, `hasError`, `hasData`), which
allow eight combinations when only four make sense.

## The essentials

```swift
enum Direction: String, CaseIterable {     // raw values + list of all cases
    case north, south, east, west
}
Direction.allCases.count                    // 4
Direction(rawValue: "east")                 // Optional(.east)
Direction.north.rawValue                    // "north"

enum Barcode {                               // associated values
    case upc(Int, Int, Int, Int)
    case qr(String)
}
let code = Barcode.qr("https://swift.org")
switch code {
case let .upc(system, maker, product, check):
    print(system, maker, product, check)
case .qr(let text):
    print(text)
}

if case .qr(let text) = code { print("QR:", text) }   // match a single case

enum Light {
    case on, off
    mutating func toggle() { self = (self == .on) ? .off : .on }
    var symbol: String {                      // computed property
        switch self {
        case .on: "lightbulb.fill"
        case .off: "lightbulb"
        }
    }
}

indirect enum Tree {                          // recursive data
    case leaf(Int)
    case node(Tree, Tree)
    var sum: Int {
        switch self {
        case .leaf(let v): v
        case let .node(l, r): l.sum + r.sum
        }
    }
}
```

You'll see enums everywhere in Apple APIs: `Optional`, `Result`, `.headline`,
`.easeInOut` and SwiftUI's `ColorScheme` are all enums or enum-like types.

## Predict
If you add `case northEast` to `Direction`, what happens to a `switch` over it
that has no `default`?

## Common mistakes
- Adding `default:` to switches over your own enums. You lose the compiler's
  "you forgot a case" warning. List the cases.
- Using strings for state (`status == "loading"`). One typo and it silently breaks.
- Forgetting `indirect` on a recursive enum. The compiler will tell you.

## Exercises
Compass directions, coin raw values, shape areas from associated values, a
generic `LoadState`, a mutating traffic light, an expression evaluator, a
command parser. ★ 1–2, 5 · ★★ 3–4 · ★★★ 6–7

## Check yourself
1. What's the difference between a raw value and an associated value?
2. Why is `LoadState` better than separate `isLoading`/`error`/`data` properties?
3. When do you need `indirect`?

<details><summary>Answers</summary>

1. A raw value is a fixed constant per case (the same every time); associated
   values are data attached to a particular value of a case.
2. It makes invalid combinations impossible to represent.
3. When a case contains the enum itself (recursion).
4. (Predict) A compile error until you handle `.northEast`. That's the point.
</details>

**Read more:** The Swift Programming Language: "Enumerations".
