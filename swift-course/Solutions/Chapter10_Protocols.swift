// Chapter 10 — Protocols and extensions
// Lesson: Lessons/10-protocols.md      Tests: swift test --filter Chapter10

/// 1. A protocol with a requirement, plus default behaviour in an extension.
protocol Summarizable {
    var summary: String { get }
}

extension Summarizable {
    /// Default implementation: the summary uppercased, followed by "!".
    func shout() -> String {
        // SOLUTION-BEGIN
        return summary.uppercased() + "!"
        // SOLUTION-END: return ""
    }
}

/// 2. Conform: summary is "<title> by <author>".
struct Book: Summarizable {
    var title: String
    var author: String

    var summary: String {
        // SOLUTION-BEGIN
        return "\(title) by \(author)"
        // SOLUTION-END: return ""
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
        // SOLUTION-BEGIN
        let parts = text.split(separator: ".", omittingEmptySubsequences: false).map { Int($0) }
        guard parts.count == 3, let major = parts[0], let minor = parts[1], let patch = parts[2] else {
            return nil
        }
        self.init(major, minor, patch)
        // SOLUTION-END: return nil
    }

    var description: String {
        // SOLUTION-BEGIN
        return "\(major).\(minor).\(patch)"
        // SOLUTION-END: return ""
    }

    static func < (lhs: Version, rhs: Version) -> Bool {
        // SOLUTION-BEGIN
        return (lhs.major, lhs.minor, lhs.patch) < (rhs.major, rhs.minor, rhs.patch)
        // SOLUTION-END: return false
    }
}

/// 4. Extend a type you don't own.
extension Int {
    /// The decimal digits: 1234.digits → [1, 2, 3, 4]; 0 → [0]; -56 → [5, 6].
    var digits: [Int] {
        // SOLUTION-BEGIN
        return String(magnitude).compactMap { $0.wholeNumberValue }
        // SOLUTION-END: return []
    }

    /// True for 2, 3, 5, 7, 11, … (numbers below 2 are not prime).
    var isPrime: Bool {
        // SOLUTION-BEGIN
        guard self >= 2 else { return false }
        var divisor = 2
        while divisor * divisor <= self {
            if self % divisor == 0 { return false }
            divisor += 1
        }
        return true
        // SOLUTION-END: return false
    }
}

/// 5. A constrained extension: only arrays of numbers get `average`.
extension Array where Element: BinaryInteger {
    /// The mean as a Double, or nil when empty.
    var average: Double? {
        // SOLUTION-BEGIN
        guard !isEmpty else { return nil }
        return Double(reduce(0, +)) / Double(count)
        // SOLUTION-END: return nil
    }
}

extension Collection {
    /// A subscript that returns nil instead of crashing: [1, 2][safe: 5] → nil.
    subscript(safe index: Index) -> Element? {
        // SOLUTION-BEGIN
        return indices.contains(index) ? self[index] : nil
        // SOLUTION-END: return nil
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
    // SOLUTION-BEGIN
    return "\(someone.name) is \(someone.age)"
    // SOLUTION-END: return ""
}

/// 7. Synthesized conformances: make `GridPoint` usable in a Set and comparable
/// with `==` by adding the right protocol to its declaration — no code needed.
// SOLUTION-BEGIN
struct GridPoint: Hashable {
// SOLUTION-END: struct GridPoint { // TODO: add a conformance so GridPoint works in a Set
    var x: Int
    var y: Int
}

/// The number of distinct points.
func distinctCount(_ points: [GridPoint]) -> Int {
    // SOLUTION-BEGIN
    return Set(points).count
    // SOLUTION-END: return points.count
}
