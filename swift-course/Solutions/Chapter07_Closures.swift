// Chapter 07 — Closures
// Lesson: Lessons/07-closures.md      Tests: swift test --filter Chapter07

/// 1. Sort shortest first; words of equal length go alphabetically.
func sortedByLength(_ words: [String]) -> [String] {
    // SOLUTION-BEGIN
    return words.sorted { lhs, rhs in
        lhs.count == rhs.count ? lhs < rhs : lhs.count < rhs.count
    }
    // SOLUTION-END: return words
}

/// 2. Return a closure that counts how many times it has been called:
/// first call → 1, second → 2, and so on. Each counter is independent.
func makeCounter() -> () -> Int {
    // SOLUTION-BEGIN
    var count = 0
    return {
        count += 1
        return count
    }
    // SOLUTION-END: return { 0 }
}

/// 3. Run every step in order, feeding each result into the next.
/// runPipeline(2, [{ $0 + 1 }, { $0 * 10 }]) → 30. Hint: `reduce`.
func runPipeline(_ value: Int, _ steps: [(Int) -> Int]) -> Int {
    // SOLUTION-BEGIN
    return steps.reduce(value) { result, step in step(result) }
    // SOLUTION-END: return value
}

/// 4. A button that stores tap handlers (escaping closures) and calls them all.
final class TapButton {
    let title: String
    private var handlers: [(String) -> Void] = []

    init(title: String) { self.title = title }

    /// Store `handler` so it runs on every later tap.
    func onTap(_ handler: @escaping (String) -> Void) {
        // SOLUTION-BEGIN
        handlers.append(handler)
        // SOLUTION-END:
    }

    /// Call every stored handler with the button's title.
    func tap() {
        // SOLUTION-BEGIN
        for handler in handlers {
            handler(title)
        }
        // SOLUTION-END:
    }
}

/// 5. Only build the message when logging is enabled. `@autoclosure` turns
/// the argument into a closure, so expensive work is skipped when not needed.
func logMessage(enabled: Bool, _ message: @autoclosure () -> String) -> String? {
    // SOLUTION-BEGIN
    return enabled ? message() : nil
    // SOLUTION-END: return nil
}

/// 6. Wrap `function` so each distinct input is computed only once; later
/// calls with the same input return the cached result.
func memoize(_ function: @escaping (Int) -> Int) -> (Int) -> Int {
    // SOLUTION-BEGIN
    var cache: [Int: Int] = [:]
    return { input in
        if let cached = cache[input] { return cached }
        let result = function(input)
        cache[input] = result
        return result
    }
    // SOLUTION-END: return function
}

/// 7. Using trailing-closure syntax with `map` and `filter`, return the
/// names (uppercased) of people aged 18 or over, in their original order.
func adultNames(_ people: [(name: String, age: Int)]) -> [String] {
    // SOLUTION-BEGIN
    return people.filter { $0.age >= 18 }.map { $0.name.uppercased() }
    // SOLUTION-END: return []
}
