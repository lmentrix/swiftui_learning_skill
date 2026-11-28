// Chapter 08 — Structs, classes, properties, initializers, inheritance
// Lesson: Lessons/08-structs-and-classes.md      Tests: swift test --filter Chapter08

/// 1. A value type with computed properties and a mutating method.
struct Rectangle: Equatable {
    var width: Double
    var height: Double

    /// width × height
    var area: Double {
        // TODO: write your code here
        return 0
    }

    /// 2 × (width + height)
    var perimeter: Double {
        // TODO: write your code here
        return 0
    }

    var isSquare: Bool {
        // TODO: write your code here
        return false
    }

    /// Return a new, scaled rectangle; `self` is unchanged.
    func scaled(by factor: Double) -> Rectangle {
        // TODO: write your code here
        return self
    }

    /// Scale this rectangle itself. Methods that change a struct are `mutating`.
    mutating func scale(by factor: Double) {
        // TODO: write your code here
    }
}

/// 2. A computed property with a getter AND a setter.
struct Temperature {
    var celsius: Double

    /// Reading converts from Celsius; writing updates `celsius`.
    var fahrenheit: Double {
        get {
            // TODO: write your code here
            return 0
        }
        set {
            // TODO: write your code here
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
        // TODO: write your code here
    }

    /// Take money out if there is enough; return whether it worked.
    /// Ignore zero or negative amounts (return false).
    func withdraw(_ amount: Int) -> Bool {
        // TODO: write your code here
        return false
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
        // TODO: write your code here
        return super.name
    }

    /// π r²  (use `Double.pi`)
    override func area() -> Double {
        // TODO: write your code here
        return super.area()
    }
}

final class Square: Shape {
    let side: Double
    init(side: Double) { self.side = side }

    override var name: String {
        // TODO: write your code here
        return super.name
    }

    override func area() -> Double {
        // TODO: write your code here
        return super.area()
    }
}

/// 5. A failable initializer. Accept the address only if it has exactly one
/// "@", text before it, and a "." somewhere after it, e.g. "ada@example.com".
struct EmailAddress {
    let value: String

    init?(_ raw: String) {
        // TODO: write your code here
        return nil
    }
}
