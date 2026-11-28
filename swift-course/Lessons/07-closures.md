# 07 · Closures

**Exercises:** `Sources/Exercises/Chapter07_Closures.swift` · **Check:** `swift test --filter Chapter07`

## Why
A closure is a function you write inline, without a name. Every SwiftUI button
action, every `map`, every completion handler is a closure. Read and write them
fluently and half of SwiftUI's syntax stops looking magical.

## Mental model
A closure is code **plus the variables it captured** from where it was written.
It keeps those variables alive and can change them, even after the surrounding
function has returned.

```
func makeCounter() -> () -> Int {
    var count = 0            ┐
    return {                 │ the closure captures `count`;
        count += 1           │ each counter gets its own box
        return count         │
    }                        ┘
}
```

## The essentials

```swift
let names = ["Lin", "Ada", "Grace"]

// Full form → shorthand, all equivalent
names.sorted(by: { (a: String, b: String) -> Bool in return a < b })
names.sorted(by: { a, b in a < b })
names.sorted { $0 < $1 }        // trailing closure + shorthand arguments
names.sorted(by: <)             // an operator is a function too

// Trailing closures: when the last argument is a closure, write it outside the ()
names.forEach { print($0) }
// SwiftUI: Button("Save") { save() }  ← the action is a trailing closure

// Multiple trailing closures (also common in SwiftUI)
func load(success: () -> Void, failure: () -> Void) { success() }
load {
    print("ok")
} failure: {
    print("failed")
}

// Escaping: the closure is stored and runs later
final class Downloader {
    var completion: ((String) -> Void)?
    func start(completion: @escaping (String) -> Void) {
        self.completion = completion       // stored, so it must be @escaping
    }
}

// Autoclosure: wrap an argument so it's only evaluated if needed
func debugLog(_ message: @autoclosure () -> String, enabled: Bool) {
    if enabled { print(message()) }
}
debugLog("expensive \(names.count)", enabled: false)   // string never built
```

**Non-escaping** closures (the default) run before the function returns, which
is why `map` and `sorted` don't need `@escaping`. **Escaping** closures outlive
the call, so they can create retain cycles (chapter 13).

## Predict
```swift
var total = 0
let add = { (n: Int) in total += n }
add(5); add(10)
print(total)
```

## Common mistakes
- `$0`/`$1` in long closures. Name the parameters once the body is more than one line.
- Assuming a captured variable is copied. It's captured by reference, so later changes are visible.
- Strongly capturing `self` in a stored closure on a class, which leaks memory. See `[weak self]` in chapter 13.

## Exercises
Custom sorting, a counter factory, pipelines with `reduce`, storing escaping
handlers, `@autoclosure`, memoization, trailing-closure chains.
★ 1, 7 · ★★ 2–5 · ★★★ 6

## Check yourself
1. What does "capture" mean?
2. When must a closure parameter be marked `@escaping`?
3. Rewrite `numbers.map({ (n: Int) -> Int in return n * 2 })` in the shortest form.

<details><summary>Answers</summary>

1. The closure keeps a reference to variables from the scope where it was
   created, so they stay alive and can be changed.
2. When the closure may be called after the function returns (stored, or run later).
3. `numbers.map { $0 * 2 }`.
4. (Predict) `15`.
</details>

**Read more:** The Swift Programming Language: "Closures".
