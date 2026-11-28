# 01 · Basics: values, types and operators

**Exercises:** `Sources/Exercises/Chapter01_Basics.swift` · **Check:** `swift test --filter Chapter01`

## Why
Every program is values being stored, combined and compared. Swift is strict
about *what kind* of value each thing is, which catches whole classes of bugs
before your app ever runs.

## Mental model
A name points at a value of one fixed **type**. `let` means the value never
changes; `var` means it can. The compiler usually works out the type for you
(*type inference*), but it never changes the type later.

```
let pi = 3.14159        →   pi : Double   (fixed forever)
var score = 0           →   score : Int   (value can change, type can't)
```

## The essentials

```swift
let maximumLives = 3                 // constant: prefer let, switch to var only when needed
var lives = maximumLives
lives -= 1

let height: Double = 1.82            // explicit type annotation
let name = "Ada"                     // String
let isReady = true                   // Bool

// Number types never mix silently:
let apples = 3
let price = 0.5
let cost = Double(apples) * price    // convert explicitly → 1.5

// Integer division drops the fraction; % is the remainder
17 / 5      // 3
17 % 5      // 2
17.0 / 5    // 3.4

// Comparison and logic
lives > 0 && isReady                 // and
lives == 0 || !isReady               // or, not

// Tuples group a few values without declaring a type
let size = (width: 1920, height: 1080)
size.width                           // 1920
let (w, h) = size                    // destructure

// Overflow is a crash, not a silent wrap
let small: Int8 = 127
// small + 1                         // 💥 runtime trap
small.addingReportingOverflow(1)     // (partialValue: -128, overflow: true)
small &+ 1                           // -128: explicit "wrapping" operator
```

Readability helpers: `1_000_000` is the same as `1000000`; `min`, `max` and
`abs` are global functions.

## Predict
What is the type of `let x = 7 / 2`, and its value? What about `let y = 7.0 / 2`?

## Common mistakes
- Using `var` everywhere. The compiler warns "never mutated", so listen to it:
  `let` documents intent and prevents accidents.
- `Int / Int` when you wanted a fraction. Convert *before* dividing: `Double(a) / Double(b)`.
- Expecting overflow to wrap like in C. In Swift it stops the program, on purpose.

## Exercises
1–8 in the exercise file: seconds in hours, °C→°F, even numbers, swapping a
tuple, quotient and remainder, clamping, averaging, and overflow detection.
★ 1–4 · ★★ 5–7 · ★★★ 8

## Check yourself
1. Why can't you write `let total = 3 + 0.5 * someInt` when `someInt` is an `Int`?
2. When should you choose `var` over `let`?
3. What does a named tuple give you over a plain one?

<details><summary>Answers</summary>

1. `0.5` is a `Double` and `someInt` is an `Int`; Swift won't multiply different
   number types. Write `Double(someInt)`.
2. Only when the value genuinely has to change after it's first set.
3. Self-documenting access (`result.quotient` instead of `result.0`).
4. (Predict) `x` is `Int` 3; `y` is `Double` 3.5.
</details>

**Read more:** The Swift Programming Language: "The Basics", "Basic Operators".
