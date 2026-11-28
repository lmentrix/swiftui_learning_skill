// Chapter 09 — Enums
// Lesson: Lessons/09-enums.md      Tests: swift test --filter Chapter09

/// 1. Simple cases with computed properties and methods.
enum CompassPoint: String, CaseIterable {
    case north, east, south, west

    var opposite: CompassPoint {
        // TODO: write your code here
        return self
    }

    /// Turn 90° clockwise: north → east → south → west → north.
    func turnedRight() -> CompassPoint {
        // TODO: write your code here
        return self
    }
}

/// 2. Raw values.
enum Coin: Int {
    case penny = 1, nickel = 5, dime = 10, quarter = 25
}

/// Total value in cents. Hint: `rawValue`.
func totalCents(_ coins: [Coin]) -> Int {
    // TODO: write your code here
    return 0
}

/// 3. Associated values.
enum Figure {
    case circle(radius: Double)
    case rectangle(width: Double, height: Double)
    case triangle(base: Double, height: Double)

    var area: Double {
        // TODO: write your code here
        return 0
    }
}

/// 4. A generic enum that models loading — the same shape SwiftUI screens use.
enum LoadState<Value> {
    case idle
    case loading
    case loaded(Value)
    case failed(message: String)

    var isLoading: Bool {
        // TODO: write your code here
        return false
    }

    /// The loaded value, or nil in every other state.
    var value: Value? {
        // TODO: write your code here
        return nil
    }
}

/// 5. A mutating method on an enum: red → green → yellow → red.
enum TrafficLight {
    case red, yellow, green

    mutating func advance() {
        // TODO: write your code here
    }
}

/// 6. A recursive (`indirect`) enum: a tiny arithmetic language.
indirect enum Expression {
    case number(Int)
    case add(Expression, Expression)
    case multiply(Expression, Expression)
    case negate(Expression)

    func evaluate() -> Int {
        // TODO: write your code here
        return 0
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
        // TODO: write your code here
        return nil
    }
}
