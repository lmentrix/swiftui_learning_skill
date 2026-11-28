// Chapter 11 — Generics, `some` and `any`
// Lesson: Lessons/11-generics.md      Tests: swift test --filter Chapter11

/// 1. A generic last-in, first-out stack.
struct Stack<Element> {
    private var items: [Element] = []

    var isEmpty: Bool {
        // SOLUTION-BEGIN
        return items.isEmpty
        // SOLUTION-END: return true
    }

    var count: Int {
        // SOLUTION-BEGIN
        return items.count
        // SOLUTION-END: return 0
    }

    /// The top element without removing it.
    var peek: Element? {
        // SOLUTION-BEGIN
        return items.last
        // SOLUTION-END: return nil
    }

    mutating func push(_ element: Element) {
        // SOLUTION-BEGIN
        items.append(element)
        // SOLUTION-END:
    }

    /// Remove and return the top element, or nil when empty.
    mutating func pop() -> Element? {
        // SOLUTION-BEGIN
        return items.popLast()
        // SOLUTION-END: return nil
    }
}

/// 2. A generic function with a constraint: works for Int, String, Double…
func largest<T: Comparable>(_ values: [T]) -> T? {
    // SOLUTION-BEGIN
    guard var best = values.first else { return nil }
    for value in values where value > best {
        best = value
    }
    return best
    // SOLUTION-END: return nil
}

/// 3. How many times `value` appears in `array`.
func countOccurrences<T: Equatable>(of value: T, in array: [T]) -> Int {
    // SOLUTION-BEGIN
    return array.filter { $0 == value }.count
    // SOLUTION-END: return 0
}

/// 4. The first element that appears a second time, or nil.
/// [3, 1, 4, 1, 5, 3] → 1 (its second appearance comes before 3's).
func firstDuplicate<T: Hashable>(_ values: [T]) -> T? {
    // SOLUTION-BEGIN
    var seen = Set<T>()
    for value in values {
        if !seen.insert(value).inserted { return value }
    }
    return nil
    // SOLUTION-END: return nil
}

/// 5. A generic type with two type parameters.
struct Pair<First, Second> {
    var first: First
    var second: Second
}

/// Combine two arrays into pairs, stopping at the shorter one:
/// ([1, 2, 3], ["a", "b"]) → [Pair(1, "a"), Pair(2, "b")]. Hint: `zip`.
func makePairs<A, B>(_ firsts: [A], _ seconds: [B]) -> [Pair<A, B>] {
    // SOLUTION-BEGIN
    return zip(firsts, seconds).map { Pair(first: $0, second: $1) }
    // SOLUTION-END: return []
}

/// 6. A protocol with an associated type.
protocol Container {
    associatedtype Item
    var items: [Item] { get }
}

struct Shelf: Container {
    var items: [String]
}

/// Do two containers hold the same items in the same order? The `where`
/// clause says both must hold the same, Equatable, kind of item.
func haveSameItems<A: Container, B: Container>(_ a: A, _ b: B) -> Bool
where A.Item == B.Item, A.Item: Equatable {
    // SOLUTION-BEGIN
    return a.items == b.items
    // SOLUTION-END: return false
}

/// 7. Existentials (`any`) let one array hold different concrete types.
protocol HasArea {
    var area: Double { get }
}

struct Tile: HasArea {
    var side: Double
    var area: Double { side * side }
}

struct Disk: HasArea {
    var radius: Double
    var area: Double { .pi * radius * radius }
}

/// Sum of all areas.
func totalArea(_ shapes: [any HasArea]) -> Double {
    // SOLUTION-BEGIN
    return shapes.reduce(0) { $0 + $1.area }
    // SOLUTION-END: return 0
}

/// An opaque return type (`some`): the caller knows it is "some HasArea",
/// the compiler knows it is exactly `Tile`. Return a Tile whose area is `area`.
func makeTile(withArea area: Double) -> some HasArea {
    // SOLUTION-BEGIN
    return Tile(side: area.squareRoot())
    // SOLUTION-END: return Tile(side: 0)
}
