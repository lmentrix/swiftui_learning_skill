// Chapter 15 — Advanced features SwiftUI is built on:
// property wrappers, result builders, key paths, subscripts, operators
// Lesson: Lessons/15-advanced-features.md      Tests: swift test --filter Chapter15

/// 1. A property wrapper — the same mechanism as SwiftUI's @State and
/// @AppStorage. Keep the wrapped value inside `range`, both on init and set.
@propertyWrapper
struct Clamped<Value: Comparable> {
    private var value: Value
    let range: ClosedRange<Value>

    init(wrappedValue: Value, _ range: ClosedRange<Value>) {
        self.range = range
        // TODO: write your code here
        self.value = wrappedValue
    }

    var wrappedValue: Value {
        get { value }
        set {
            // TODO: write your code here
            value = newValue
        }
    }
}

struct SpeakerSettings {
    @Clamped(0...100) var volume = 50
    @Clamped(0.5...2.0) var playbackSpeed = 1.0
}

/// 2. A result builder — the same mechanism as SwiftUI's @ViewBuilder.
/// It turns the lines inside a closure into one `[String]`, supporting
/// `if`, `if/else` and `for` loops.
@resultBuilder
enum ListBuilder {
    /// A single line of the closure becomes a one-element list.
    static func buildExpression(_ line: String) -> [String] {
        // TODO: write your code here
        return []
    }

    /// All the lines of a block are joined into one list.
    static func buildBlock(_ parts: [String]...) -> [String] {
        // TODO: write your code here
        return []
    }

    /// `if` without `else`: nil when the condition was false.
    static func buildOptional(_ part: [String]?) -> [String] {
        // TODO: write your code here
        return []
    }

    static func buildEither(first part: [String]) -> [String] {
        // TODO: write your code here
        return []
    }

    static func buildEither(second part: [String]) -> [String] {
        // TODO: write your code here
        return []
    }

    /// `for` loops: one list per iteration.
    static func buildArray(_ parts: [[String]]) -> [String] {
        // TODO: write your code here
        return []
    }
}

func makeList(@ListBuilder _ content: () -> [String]) -> [String] {
    content()
}

/// 3. Key paths: a reference to a property, like `\Person.age`.
/// SwiftUI uses them in `ForEach(items, id: \.id)` and SwiftData `@Query(sort:)`.
func sorted<Item, Value: Comparable>(_ items: [Item], by keyPath: KeyPath<Item, Value>) -> [Item] {
    // TODO: write your code here
    return items
}

/// Extract one property from each item: pluck(people, \.name) → names.
func pluck<Item, Value>(_ items: [Item], _ keyPath: KeyPath<Item, Value>) -> [Value] {
    // TODO: write your code here
    return []
}

/// 4. Custom subscripts: matrix[row, column] reads and writes a cell.
struct Matrix: Equatable {
    let rows: Int
    let columns: Int
    private var grid: [Double]

    init(rows: Int, columns: Int) {
        self.rows = rows
        self.columns = columns
        grid = Array(repeating: 0, count: rows * columns)
    }

    subscript(row: Int, column: Int) -> Double {
        get {
            // TODO: write your code here
            return 0
        }
        set {
            // TODO: write your code here
        }
    }
}

/// 5. Operator overloading and a custom operator.
struct Vector2: Equatable {
    var x: Double
    var y: Double

    static func + (lhs: Vector2, rhs: Vector2) -> Vector2 {
        // TODO: write your code here
        return lhs
    }

    static func * (vector: Vector2, scale: Double) -> Vector2 {
        // TODO: write your code here
        return vector
    }

    static prefix func - (vector: Vector2) -> Vector2 {
        // TODO: write your code here
        return vector
    }

    /// `+=` comes from `+`.
    static func += (lhs: inout Vector2, rhs: Vector2) {
        // TODO: write your code here
    }
}

/// The dot product: a • b = a.x * b.x + a.y * b.y
infix operator •: MultiplicationPrecedence

func • (lhs: Vector2, rhs: Vector2) -> Double {
    // TODO: write your code here
    return 0
}
