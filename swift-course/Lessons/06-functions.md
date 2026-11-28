# 06 · Functions

**Exercises:** `Sources/Exercises/Chapter06_Functions.swift` · **Check:** `swift test --filter Chapter06`

## Why
Functions name a piece of work so you can reuse it and reason about it. Swift's
argument labels make calls read like sentences, and because functions are
values you can pass them around. SwiftUI relies on this everywhere.

## Mental model
A function has a **type**, written `(ParameterTypes) -> ReturnType`. For example
`(Int) -> Int` is "takes an Int, gives an Int". Anything with that type can be
stored in a variable, passed as an argument, or returned, just like a number.

## The essentials

```swift
// Argument label (outside) vs. parameter name (inside)
func move(from start: Int, by step: Int = 1) -> Int {
    start + step                 // single expression: implicit return
}
move(from: 3)                    // 4: default value used
move(from: 3, by: 5)             // 8

// _ removes the label when the meaning is obvious
func square(_ x: Int) -> Int { x * x }
square(4)

// Variadic parameters
func average(_ values: Double...) -> Double {
    values.isEmpty ? 0 : values.reduce(0, +) / Double(values.count)
}
average(1, 2, 3)

// inout: modify the caller's variable (note the & at the call site)
func reset(_ value: inout Int) { value = 0 }
var lives = 3
reset(&lives)

// Multiple return values via a tuple
func bounds(_ xs: [Int]) -> (low: Int, high: Int)? {
    guard let low = xs.min(), let high = xs.max() else { return nil }
    return (low, high)
}

// Functions are values
let operation: (Int, Int) -> Int = (+)
operation(2, 3)                                 // 5
func apply(_ f: (Int) -> Int, to x: Int) -> Int { f(x) }
apply(square, to: 5)                            // 25

// Returning a function
func makeAdder(_ amount: Int) -> (Int) -> Int {
    { $0 + amount }
}
let addTen = makeAdder(10)
addTen(5)                                       // 15

// Nested functions keep helpers private to one task
func countWords(_ text: String) -> Int {
    func isWord(_ s: Substring) -> Bool { !s.isEmpty }
    return text.split(separator: " ").filter(isWord).count
}
```

## Predict
`func f(_ x: inout Int) { x *= 2 }`. What is `n` after `var n = 5; f(&n); f(&n)`?

## Common mistakes
- Labels that don't read well. Aim for `remove(at:)`, `insert(_:at:)`, `greet(_:)`;
  read the call site aloud.
- Reaching for `inout` when returning a new value would be clearer.
- Deep recursion without a base case: it never stops (stack overflow).

## Exercises
Default parameters, variadics, `inout`, higher-order functions, returning
functions, recursion, composition, a one-pass min/max. ★ 1–3 · ★★ 4–6 · ★★★ 7–8

## Check yourself
1. What's the type of `func isEven(_ n: Int) -> Bool`?
2. Why does `compose` need `@escaping` on its parameters but `applyTwice` doesn't?
3. What's the difference between an argument label and a parameter name?

<details><summary>Answers</summary>

1. `(Int) -> Bool`.
2. `compose` stores the functions inside the closure it returns, so they outlive
   the call. `applyTwice` only uses its function during the call. (More in chapter 07.)
3. The label is used by callers; the name is used inside the body.
4. (Predict) `20`.
</details>

**Read more:** The Swift Programming Language: "Functions".
