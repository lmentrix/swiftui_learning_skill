// Chapter 07 — Closures
// Lesson: Lessons/07-closures.md      Tests: swift test --filter Chapter07

/// 1. Sort shortest first; words of equal length go alphabetically.
func sortedByLength(_ words: [String]) -> [String] {
    // TODO: write your code here
    return words
}

/// 2. Return a closure that counts how many times it has been called:
/// first call → 1, second → 2, and so on. Each counter is independent.
func makeCounter() -> () -> Int {
    // TODO: write your code here
    return { 0 }
}

/// 3. Run every step in order, feeding each result into the next.
/// runPipeline(2, [{ $0 + 1 }, { $0 * 10 }]) → 30. Hint: `reduce`.
func runPipeline(_ value: Int, _ steps: [(Int) -> Int]) -> Int {
    // TODO: write your code here
    return value
}

/// 4. A button that stores tap handlers (escaping closures) and calls them all.
final class TapButton {
    let title: String
    private var handlers: [(String) -> Void] = []

    init(title: String) { self.title = title }

    /// Store `handler` so it runs on every later tap.
    func onTap(_ handler: @escaping (String) -> Void) {
        // TODO: write your code here
    }

    /// Call every stored handler with the button's title.
    func tap() {
        // TODO: write your code here
    }
}

/// 5. Only build the message when logging is enabled. `@autoclosure` turns
/// the argument into a closure, so expensive work is skipped when not needed.
func logMessage(enabled: Bool, _ message: @autoclosure () -> String) -> String? {
    // TODO: write your code here
    return nil
}

/// 6. Wrap `function` so each distinct input is computed only once; later
/// calls with the same input return the cached result.
func memoize(_ function: @escaping (Int) -> Int) -> (Int) -> Int {
    // TODO: write your code here
    return function
}

/// 7. Using trailing-closure syntax with `map` and `filter`, return the
/// names (uppercased) of people aged 18 or over, in their original order.
func adultNames(_ people: [(name: String, age: Int)]) -> [String] {
    // TODO: write your code here
    return []
}
