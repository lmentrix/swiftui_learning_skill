// Chapter 05 — Control flow and pattern matching
// Lesson: Lessons/05-control-flow.md      Tests: swift test --filter Chapter05

/// 1. FizzBuzz for 1...n: "Fizz" for multiples of 3, "Buzz" for 5,
/// "FizzBuzz" for both, otherwise the number. Return an empty array for n < 1.
func fizzBuzz(upTo n: Int) -> [String] {
    // SOLUTION-BEGIN
    guard n >= 1 else { return [] }
    return (1...n).map { number in
        switch (number % 3, number % 5) {
        case (0, 0): "FizzBuzz"
        case (0, _): "Fizz"
        case (_, 0): "Buzz"
        default: String(number)
        }
    }
    // SOLUTION-END: return []
}

/// 2. Letter grade: 90...100 "A", 80..<90 "B", 70..<80 "C", 60..<70 "D",
/// 0..<60 "F", anything else "Invalid". Use `switch` with ranges.
func letterGrade(for score: Int) -> String {
    // SOLUTION-BEGIN
    switch score {
    case 90...100: return "A"
    case 80..<90: return "B"
    case 70..<80: return "C"
    case 60..<70: return "D"
    case 0..<60: return "F"
    default: return "Invalid"
    }
    // SOLUTION-END: return ""
}

/// 3. Describe a point: "origin", "on the x-axis", "on the y-axis",
/// "on the diagonal" (x == y), or "elsewhere". Check them in that order.
func describe(point: (x: Int, y: Int)) -> String {
    // SOLUTION-BEGIN
    switch point {
    case (0, 0): return "origin"
    case (_, 0): return "on the x-axis"
    case (0, _): return "on the y-axis"
    case let (x, y) where x == y: return "on the diagonal"
    default: return "elsewhere"
    }
    // SOLUTION-END: return ""
}

/// 4. Collatz: count the steps to reach 1. Even → n / 2, odd → 3n + 1.
/// collatzSteps(6) → 8 (6, 3, 10, 5, 16, 8, 4, 2, 1). Assume n ≥ 1.
func collatzSteps(_ n: Int) -> Int {
    // SOLUTION-BEGIN
    var value = n
    var steps = 0
    while value != 1 {
        value = value.isMultiple(of: 2) ? value / 2 : 3 * value + 1
        steps += 1
    }
    return steps
    // SOLUTION-END: return 0
}

/// 5. Find the first (row, column) where `target` appears in `grid`, or nil.
/// Scan row by row. Try a labeled `break`/`return` from nested loops.
func position(of target: Int, in grid: [[Int]]) -> (row: Int, column: Int)? {
    // SOLUTION-BEGIN
    for (row, values) in grid.enumerated() {
        for (column, value) in values.enumerated() where value == target {
            return (row, column)
        }
    }
    return nil
    // SOLUTION-END: return nil
}

/// 6. Name the runtime type: "Int", "Double", "String", "Array of Int",
/// or "Something else". Use `switch` with `case let x as Type` / `case is Type`.
func classify(_ value: Any) -> String {
    // SOLUTION-BEGIN
    switch value {
    case is Int: return "Int"
    case is Double: return "Double"
    case is String: return "String"
    case is [Int]: return "Array of Int"
    default: return "Something else"
    }
    // SOLUTION-END: return ""
}

/// 7. Leap year: divisible by 4, except centuries, unless divisible by 400.
func isLeapYear(_ year: Int) -> Bool {
    // SOLUTION-BEGIN
    return (year.isMultiple(of: 4) && !year.isMultiple(of: 100)) || year.isMultiple(of: 400)
    // SOLUTION-END: return false
}
