// Chapter 08 — Structs, classes, properties, initializers, inheritance
// Lesson: Lessons/08-structs-and-classes.md      Tests: swift test --filter Chapter08

/// 1. A value type with computed properties and a mutating method.
struct Rectangle: Equatable {
    var width: Double
    var height: Double

    /// width × height
    var area: Double {
        // SOLUTION-BEGIN
        return width * height
        // SOLUTION-END: return 0
    }

    /// 2 × (width + height)
    var perimeter: Double {
        // SOLUTION-BEGIN
        return 2 * (width + height)
        // SOLUTION-END: return 0
    }

    var isSquare: Bool {
        // SOLUTION-BEGIN
        return width == height
        // SOLUTION-END: return false
    }

    /// Return a new, scaled rectangle; `self` is unchanged.
    func scaled(by factor: Double) -> Rectangle {
        // SOLUTION-BEGIN
        return Rectangle(width: width * factor, height: height * factor)
        // SOLUTION-END: return self
    }

    /// Scale this rectangle itself. Methods that change a struct are `mutating`.
    mutating func scale(by factor: Double) {
        // SOLUTION-BEGIN
        self = scaled(by: factor)
        // SOLUTION-END:
    }
}

/// 2. A computed property with a getter AND a setter.
struct Temperature {
    var celsius: Double

    /// Reading converts from Celsius; writing updates `celsius`.
    var fahrenheit: Double {
        get {
            // SOLUTION-BEGIN
            return celsius * 9 / 5 + 32
            // SOLUTION-END: return 0
        }
        set {
            // SOLUTION-BEGIN
            celsius = (newValue - 32) * 5 / 9
            // SOLUTION-END:
        }
    }
}

/// 3. A reference type with access control and a property observer.
final class BankAccount {
    let owner: String
    /// Outside code can read the balance but only this class can change it.
    private(set) var balance: Int {
        didSet { transactionCount += 1 }   // observers don't run during init
    }
    private(set) var transactionCount = 0

    init(owner: String, initialDeposit: Int = 0) {
        self.owner = owner
        self.balance = initialDeposit
    }

    /// Add a positive amount. Ignore zero or negative amounts.
    func deposit(_ amount: Int) {
        // SOLUTION-BEGIN
        guard amount > 0 else { return }
        balance += amount
        // SOLUTION-END:
    }

    /// Take money out if there is enough; return whether it worked.
    /// Ignore zero or negative amounts (return false).
    func withdraw(_ amount: Int) -> Bool {
        // SOLUTION-BEGIN
        guard amount > 0, amount <= balance else { return false }
        balance -= amount
        return true
        // SOLUTION-END: return false
    }
}

/// 4. Inheritance and overriding. `Shape` is the base class.
class Shape {
    var name: String { "shape" }
    func area() -> Double { 0 }
    /// e.g. "circle with area 3.14" (area rounded to two decimals)
    func summary() -> String {
        let rounded = (area() * 100).rounded() / 100
        return "\(name) with area \(rounded)"
    }
}

final class Circle: Shape {
    let radius: Double
    init(radius: Double) { self.radius = radius }

    override var name: String {
        // SOLUTION-BEGIN
        return "circle"
        // SOLUTION-END: return super.name
    }

    /// π r²  (use `Double.pi`)
    override func area() -> Double {
        // SOLUTION-BEGIN
        return Double.pi * radius * radius
        // SOLUTION-END: return super.area()
    }
}

final class Square: Shape {
    let side: Double
    init(side: Double) { self.side = side }

    override var name: String {
        // SOLUTION-BEGIN
        return "square"
        // SOLUTION-END: return super.name
    }

    override func area() -> Double {
        // SOLUTION-BEGIN
        return side * side
        // SOLUTION-END: return super.area()
    }
}

/// 5. A failable initializer. Accept the address only if it has exactly one
/// "@", text before it, and a "." somewhere after it, e.g. "ada@example.com".
struct EmailAddress {
    let value: String

    init?(_ raw: String) {
        // SOLUTION-BEGIN
        let parts = raw.split(separator: "@", omittingEmptySubsequences: false)
        guard parts.count == 2, !parts[0].isEmpty, parts[1].contains(".") else { return nil }
        value = raw
        // SOLUTION-END: return nil
    }
}
