// Chapter 10 — Protocols and extensions
// Lesson: Lessons/10-protocols.md      Tests: swift test --filter Chapter10

/// 1. A protocol with a requirement, plus default behaviour in an extension.
protocol Summarizable {
    var summary: String { get }
}

extension Summarizable {
    /// Default implementation: the summary uppercased, followed by "!".
    func shout() -> String {
        // TODO: write your code here
        return ""
    }
}

/// 2. Conform: summary is "<title> by <author>".
struct Book: Summarizable {
    var title: String
    var author: String

    var summary: String {
        // TODO: write your code here
        return ""
    }
}

/// 3. Standard-library protocols. Version(1, 2, 3) prints "1.2.3", and versions
/// compare by major, then minor, then patch.
struct Version: Comparable, CustomStringConvertible {
    let major: Int
    let minor: Int
    let patch: Int

    init(_ major: Int, _ minor: Int, _ patch: Int) {
        self.major = major
        self.minor = minor
        self.patch = patch
    }

    /// Parse "1.2.3". Return nil unless there are exactly three whole numbers.
    init?(_ text: String) {
        // TODO: write your code here
        return nil
    }

    var description: String {
        // TODO: write your code here
        return ""
    }

    static func < (lhs: Version, rhs: Version) -> Bool {
        // TODO: write your code here
        return false
    }
}

/// 4. Extend a type you don't own.
extension Int {
    /// The decimal digits: 1234.digits → [1, 2, 3, 4]; 0 → [0]; -56 → [5, 6].
    var digits: [Int] {
        // TODO: write your code here
        return []
    }

    /// True for 2, 3, 5, 7, 11, … (numbers below 2 are not prime).
    var isPrime: Bool {
        // TODO: write your code here
        return false
    }
}

/// 5. A constrained extension: only arrays of numbers get `average`.
extension Array where Element: BinaryInteger {
    /// The mean as a Double, or nil when empty.
    var average: Double? {
        // TODO: write your code here
        return nil
    }
}

extension Collection {
    /// A subscript that returns nil instead of crashing: [1, 2][safe: 5] → nil.
    subscript(safe index: Index) -> Element? {
        // TODO: write your code here
        return nil
    }
}

/// 6. Protocol composition.
protocol Named { var name: String { get } }
protocol Aged { var age: Int { get } }

struct Student: Named, Aged {
    var name: String
    var age: Int
}

/// Works with anything that is both Named and Aged: "Ada is 36".
func introduce(_ someone: some Named & Aged) -> String {
    // TODO: write your code here
    return ""
}

/// 7. Synthesized conformances: make `GridPoint` usable in a Set and comparable
/// with `==` by adding the right protocol to its declaration — no code needed.
struct GridPoint { // TODO: add a conformance so GridPoint works in a Set
    var x: Int
    var y: Int
}

/// The number of distinct points.
func distinctCount(_ points: [GridPoint]) -> Int {
    // TODO: write your code here
    return points.count
}
