// Chapter 05 — Control flow and pattern matching
// Lesson: Lessons/05-control-flow.md      Tests: swift test --filter Chapter05

/// 1. FizzBuzz for 1...n: "Fizz" for multiples of 3, "Buzz" for 5,
/// "FizzBuzz" for both, otherwise the number. Return an empty array for n < 1.
func fizzBuzz(upTo n: Int) -> [String] {
    // TODO: write your code here
    return []
}

/// 2. Letter grade: 90...100 "A", 80..<90 "B", 70..<80 "C", 60..<70 "D",
/// 0..<60 "F", anything else "Invalid". Use `switch` with ranges.
func letterGrade(for score: Int) -> String {
    // TODO: write your code here
    return ""
}

/// 3. Describe a point: "origin", "on the x-axis", "on the y-axis",
/// "on the diagonal" (x == y), or "elsewhere". Check them in that order.
func describe(point: (x: Int, y: Int)) -> String {
    // TODO: write your code here
    return ""
}

/// 4. Collatz: count the steps to reach 1. Even → n / 2, odd → 3n + 1.
/// collatzSteps(6) → 8 (6, 3, 10, 5, 16, 8, 4, 2, 1). Assume n ≥ 1.
func collatzSteps(_ n: Int) -> Int {
    // TODO: write your code here
    return 0
}

/// 5. Find the first (row, column) where `target` appears in `grid`, or nil.
/// Scan row by row. Try a labeled `break`/`return` from nested loops.
func position(of target: Int, in grid: [[Int]]) -> (row: Int, column: Int)? {
    // TODO: write your code here
    return nil
}

/// 6. Name the runtime type: "Int", "Double", "String", "Array of Int",
/// or "Something else". Use `switch` with `case let x as Type` / `case is Type`.
func classify(_ value: Any) -> String {
    // TODO: write your code here
    return ""
}

/// 7. Leap year: divisible by 4, except centuries, unless divisible by 400.
func isLeapYear(_ year: Int) -> Bool {
    // TODO: write your code here
    return false
}
