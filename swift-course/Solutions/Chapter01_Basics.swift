// Chapter 01 — Basics: constants, variables, types, operators, tuples
// Lesson: Lessons/01-basics.md      Tests: swift test --filter Chapter01

/// 1. Return how many seconds there are in `hours` hours.
func secondsIn(hours: Int) -> Int {
    // SOLUTION-BEGIN
    let secondsPerMinute = 60
    let minutesPerHour = 60
    return hours * minutesPerHour * secondsPerMinute
    // SOLUTION-END: return 0
}

/// 2. Convert Celsius to Fahrenheit: F = C × 9 / 5 + 32.
func celsiusToFahrenheit(_ celsius: Double) -> Double {
    // SOLUTION-BEGIN
    return celsius * 9 / 5 + 32
    // SOLUTION-END: return 0
}

/// 3. Return true when `number` is even. Hint: the remainder operator `%`.
func isEven(_ number: Int) -> Bool {
    // SOLUTION-BEGIN
    return number % 2 == 0
    // SOLUTION-END: return false
}

/// 4. Return the pair with its two values swapped: (1, 2) → (2, 1).
func swapPair(_ pair: (Int, Int)) -> (Int, Int) {
    // SOLUTION-BEGIN
    let (first, second) = pair
    return (second, first)
    // SOLUTION-END: return pair
}

/// 5. Return the quotient and the remainder as a named tuple: 17 by 5 → (3, 2).
func integerDivision(_ dividend: Int, by divisor: Int) -> (quotient: Int, remainder: Int) {
    // SOLUTION-BEGIN
    return (dividend / divisor, dividend % divisor)
    // SOLUTION-END: return (0, 0)
}

/// 6. Keep `value` inside `lower...upper`: clamp(15, lower: 0, upper: 10) → 10.
func clamp(_ value: Int, lower: Int, upper: Int) -> Int {
    // SOLUTION-BEGIN
    return min(max(value, lower), upper)
    // SOLUTION-END: return value
}

/// 7. Return the average of two Ints as a Double: average(of: 3, 4) → 3.5.
/// Swift never converts number types for you, so convert explicitly.
func average(of a: Int, _ b: Int) -> Double {
    // SOLUTION-BEGIN
    return Double(a + b) / 2
    // SOLUTION-END: return 0
}

/// 8. Return true if adding `a` and `b` would overflow an Int8 (range -128...127).
/// Hint: `addingReportingOverflow(_:)`. A plain `+` would crash on overflow.
func wouldOverflow(_ a: Int8, _ b: Int8) -> Bool {
    // SOLUTION-BEGIN
    return a.addingReportingOverflow(b).overflow
    // SOLUTION-END: return false
}
