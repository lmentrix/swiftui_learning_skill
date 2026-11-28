// Chapter 09 — Enums
// Lesson: Lessons/09-enums.md      Tests: swift test --filter Chapter09

/// 1. Simple cases with computed properties and methods.
enum CompassPoint: String, CaseIterable {
    case north, east, south, west

    var opposite: CompassPoint {
        // SOLUTION-BEGIN
        switch self {
        case .north: return .south
        case .east: return .west
        case .south: return .north
        case .west: return .east
        }
        // SOLUTION-END: return self
    }

    /// Turn 90° clockwise: north → east → south → west → north.
    func turnedRight() -> CompassPoint {
        // SOLUTION-BEGIN
        let all = CompassPoint.allCases
        let index = all.firstIndex(of: self)!
        return all[(index + 1) % all.count]
        // SOLUTION-END: return self
    }
}

/// 2. Raw values.
enum Coin: Int {
    case penny = 1, nickel = 5, dime = 10, quarter = 25
}

/// Total value in cents. Hint: `rawValue`.
func totalCents(_ coins: [Coin]) -> Int {
    // SOLUTION-BEGIN
    return coins.reduce(0) { $0 + $1.rawValue }
    // SOLUTION-END: return 0
}

/// 3. Associated values.
enum Figure {
    case circle(radius: Double)
    case rectangle(width: Double, height: Double)
    case triangle(base: Double, height: Double)

    var area: Double {
        // SOLUTION-BEGIN
        switch self {
        case .circle(let radius): return .pi * radius * radius
        case let .rectangle(width, height): return width * height
        case let .triangle(base, height): return base * height / 2
        }
        // SOLUTION-END: return 0
    }
}

/// 4. A generic enum that models loading — the same shape SwiftUI screens use.
enum LoadState<Value> {
    case idle
    case loading
    case loaded(Value)
    case failed(message: String)

    var isLoading: Bool {
        // SOLUTION-BEGIN
        if case .loading = self { return true }
        return false
        // SOLUTION-END: return false
    }

    /// The loaded value, or nil in every other state.
    var value: Value? {
        // SOLUTION-BEGIN
        if case .loaded(let value) = self { return value }
        return nil
        // SOLUTION-END: return nil
    }
}

/// 5. A mutating method on an enum: red → green → yellow → red.
enum TrafficLight {
    case red, yellow, green

    mutating func advance() {
        // SOLUTION-BEGIN
        switch self {
        case .red: self = .green
        case .green: self = .yellow
        case .yellow: self = .red
        }
        // SOLUTION-END:
    }
}

/// 6. A recursive (`indirect`) enum: a tiny arithmetic language.
indirect enum Expression {
    case number(Int)
    case add(Expression, Expression)
    case multiply(Expression, Expression)
    case negate(Expression)

    func evaluate() -> Int {
        // SOLUTION-BEGIN
        switch self {
        case .number(let value): return value
        case let .add(lhs, rhs): return lhs.evaluate() + rhs.evaluate()
        case let .multiply(lhs, rhs): return lhs.evaluate() * rhs.evaluate()
        case .negate(let inner): return -inner.evaluate()
        }
        // SOLUTION-END: return 0
    }
}

/// 7. Parse text commands into an enum:
/// "move 5" → .move(steps: 5), "turn north" → .turn(.north), "stop" → .stop.
/// Anything else (including "move abc") → nil.
enum Command: Equatable {
    case move(steps: Int)
    case turn(CompassPoint)
    case stop

    static func parse(_ text: String) -> Command? {
        // SOLUTION-BEGIN
        let words = text.split(separator: " ").map(String.init)
        switch words.count {
        case 1 where words[0] == "stop":
            return .stop
        case 2 where words[0] == "move":
            return Int(words[1]).map { .move(steps: $0) }
        case 2 where words[0] == "turn":
            return CompassPoint(rawValue: words[1]).map { .turn($0) }
        default:
            return nil
        }
        // SOLUTION-END: return nil
    }
}
