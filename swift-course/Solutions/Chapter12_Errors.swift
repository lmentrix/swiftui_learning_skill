// Chapter 12 — Error handling
// Lesson: Lessons/12-errors.md      Tests: swift test --filter Chapter12

import Foundation

/// 1. Throwing your own errors (with typed throws, Swift 6).
enum PasswordError: Error, Equatable {
    case empty
    case tooShort(minimum: Int)
    case missingDigit
}

/// Return the password if valid. Check in this order:
/// empty → `.empty`; fewer than 8 characters → `.tooShort(minimum: 8)`;
/// no digit → `.missingDigit`.
func validatePassword(_ password: String) throws(PasswordError) -> String {
    // SOLUTION-BEGIN
    guard !password.isEmpty else { throw .empty }
    guard password.count >= 8 else { throw .tooShort(minimum: 8) }
    guard password.contains(where: \.isNumber) else { throw .missingDigit }
    return password
    // SOLUTION-END: return ""
}

/// 2. A struct whose method throws.
enum VendingError: Error, Equatable {
    case unknownItem
    case outOfStock
    case insufficientFunds(needed: Int)
}

struct VendingMachine {
    private(set) var stock: [String: Int]
    let prices: [String: Int]

    /// Sell one `item`. Throw `.unknownItem` if it has no price,
    /// `.outOfStock` if none are left, `.insufficientFunds(needed:)` with the
    /// missing amount if `payment` is too small. On success reduce the stock
    /// by one and return the change.
    mutating func vend(_ item: String, payment: Int) throws(VendingError) -> Int {
        // SOLUTION-BEGIN
        guard let price = prices[item] else { throw .unknownItem }
        guard let count = stock[item], count > 0 else { throw .outOfStock }
        guard payment >= price else { throw .insufficientFunds(needed: price - payment) }
        stock[item] = count - 1
        return payment - price
        // SOLUTION-END: return 0
    }
}

/// 3. `Result` packages success or failure as a value.
enum ParseError: Error, Equatable {
    case invalidNumber(String)
}

/// Parse "1,2,3" into [1, 2, 3]. Any piece that is not an Int →
/// `.failure(.invalidNumber(piece))` for the first bad piece. Ignore spaces
/// around pieces. An empty string → `.success([])`.
func parseNumbers(_ text: String) -> Result<[Int], ParseError> {
    // SOLUTION-BEGIN
    var numbers: [Int] = []
    for piece in text.split(separator: ",") {
        let trimmed = piece.trimmingCharacters(in: .whitespaces)
        guard let number = Int(trimmed) else { return .failure(.invalidNumber(trimmed)) }
        numbers.append(number)
    }
    return .success(numbers)
    // SOLUTION-END: return .success([])
}

/// 4. `try?` turns a thrown error into nil. Return the first password in
/// `candidates` that passes `validatePassword`, or nil.
func firstValidPassword(_ candidates: [String]) -> String? {
    // SOLUTION-BEGIN
    for candidate in candidates {
        if let valid = try? validatePassword(candidate) { return valid }
    }
    return nil
    // SOLUTION-END: return nil
}

/// 5. `defer` runs when the scope exits, however it exits.
struct StepFailed: Error {}

/// Append each step to `log`. If a step is "fail", throw `StepFailed` instead
/// of appending it. Whether it succeeds or throws, "cleanup" must be the
/// last line of the log. Hint: one `defer` at the top.
func runSteps(_ steps: [String], log: inout [String]) throws {
    // SOLUTION-BEGIN
    defer { log.append("cleanup") }
    for step in steps {
        if step == "fail" { throw StepFailed() }
        log.append(step)
    }
    // SOLUTION-END: log.append(contentsOf: steps)
}
