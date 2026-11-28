# 05 · Control flow and pattern matching

**Exercises:** `Sources/Exercises/Chapter05_ControlFlow.swift` · **Check:** `swift test --filter Chapter05`

## Why
Programs make decisions and repeat work. Swift's `switch` is far more powerful
than in most languages: it matches ranges, tuples, types and enum payloads, and
the compiler checks that you handled every case.

## Mental model
`switch` asks "which shape does this value have?" and runs the first case that
matches. It must be **exhaustive**, so every possible value has to land
somewhere, which is why there's often a `default`. There's no fall-through:
each case ends on its own.

## The essentials

```swift
// if / else, and if as an expression (Swift 5.9+)
let temperature = 23
let feeling = if temperature > 25 { "hot" } else { "pleasant" }

// switch on ranges
switch temperature {
case ..<0: print("freezing")
case 0..<15: print("cold")
case 15...25: print("mild")
default: print("hot")
}

// switch on tuples, binding values, with where clauses
let point = (x: 2, y: 2)
switch point {
case (0, 0): print("origin")
case (let x, 0): print("on x-axis at \(x)")
case let (x, y) where x == y: print("diagonal")
default: print("somewhere else")
}

// switch on types
let value: Any = 3.5
switch value {
case let number as Int: print("Int \(number)")
case is Double: print("a Double")
default: print("other")
}

// Loops
for i in 1...3 { print(i) }              // closed range 1, 2, 3
for i in 0..<3 { print(i) }              // half-open 0, 1, 2
for i in stride(from: 10, through: 0, by: -5) { print(i) }
for n in [1, 2, 3, 4] where n.isMultiple(of: 2) { print(n) }

var countdown = 3
while countdown > 0 { countdown -= 1 }
repeat { countdown += 1 } while countdown < 3

// Labeled statements to leave nested loops
search: for row in 0..<3 {
    for column in 0..<3 where row * column == 4 {
        print("found at", row, column)
        break search
    }
}

// guard: exit early unless a condition holds
func process(_ age: Int) {
    guard age >= 0 else { return }
    print("valid")
}
```

## Predict
In the tuple `switch` above, which case matches `(0, 0)` if you move `case (let x, 0)` to the top?

## Common mistakes
- Putting a broad case before a specific one. Cases are checked top to bottom.
- Using `if`-`else if` chains where a `switch` on a tuple says it more clearly (FizzBuzz!).
- Off-by-one ranges: `0..<count` excludes `count`, `1...n` includes `n`.

## Exercises
FizzBuzz, grades with ranges, describing points, Collatz with `while`, searching
a grid, type casting, leap years. ★ 1–2, 7 · ★★ 3–4 · ★★★ 5–6

## Check yourself
1. Why does Swift require `switch` to be exhaustive?
2. What's the difference between `...` and `..<`?
3. When would you reach for a labeled `break`?

<details><summary>Answers</summary>

1. So that adding a new case (say, to an enum) makes the compiler point out
   every place you forgot to handle it.
2. Closed range (includes the end) vs. half-open (excludes the end).
3. To exit an outer loop from inside an inner loop.
4. (Predict) `(let x, 0)` would match first and print "on x-axis at 0".
</details>

**Read more:** The Swift Programming Language: "Control Flow", "Patterns".
