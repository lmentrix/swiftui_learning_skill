// Chapter 06 — Functions
// Lesson: Lessons/06-functions.md      Tests: swift test --filter Chapter06

/// 1. greet("Ada") → "Hello, Ada!"; greet("Ada", greeting: "Hi") → "Hi, Ada!"
/// Give `greeting` a default value of "Hello".
func greet(_ name: String, greeting: String = "Hello") -> String {
    // TODO: write your code here
    return ""
}

/// 2. A variadic sum: sum(1, 2, 3) → 6; sum() → 0.
func sum(_ numbers: Int...) -> Int {
    // TODO: write your code here
    return 0
}

/// 3. Double every element of the caller's array in place (`inout`).
func doubleInPlace(_ values: inout [Int]) {
    // TODO: write your code here
}

/// 4. Call `transform` on `value`, then call it again on the result.
func applyTwice(_ transform: (Int) -> Int, to value: Int) -> Int {
    // TODO: write your code here
    return value
}

/// 5. Return a function that multiplies its input by `factor`.
/// makeMultiplier(3)(5) → 15.
func makeMultiplier(_ factor: Int) -> (Int) -> Int {
    // TODO: write your code here
    return { $0 }
}

/// 6. n! computed recursively. factorial(0) → 1, factorial(5) → 120.
func factorial(_ n: Int) -> Int {
    // TODO: write your code here
    return 0
}

/// 7. Return a function that runs `first`, then `second` on its result.
func compose(_ first: @escaping (Int) -> Int, then second: @escaping (Int) -> Int) -> (Int) -> Int {
    // TODO: write your code here
    return { $0 }
}

/// 8. Smallest and largest values in one pass, or nil for an empty array.
func minMax(_ values: [Int]) -> (min: Int, max: Int)? {
    // TODO: write your code here
    return nil
}
