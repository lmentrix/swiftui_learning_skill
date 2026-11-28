// Chapter 03 — Optionals
// Lesson: Lessons/03-optionals.md      Tests: swift test --filter Chapter03

/// 1. Parse an age. Return nil unless `text` is a whole number in 0...150.
func parseAge(_ text: String) -> Int? {
    // SOLUTION-BEGIN
    guard let age = Int(text), (0...150).contains(age) else { return nil }
    return age
    // SOLUTION-END: return nil
}

/// 2. Use the nickname if there is one, otherwise the full name. Hint: `??`.
func displayName(nickname: String?, fullName: String) -> String {
    // SOLUTION-BEGIN
    return nickname ?? fullName
    // SOLUTION-END: return ""
}

/// 3. The first word with at least `minLength` characters, or nil.
func firstLongWord(in words: [String], minLength: Int) -> String? {
    // SOLUTION-BEGIN
    return words.first { $0.count >= minLength }
    // SOLUTION-END: return nil
}

/// 4. Add up the strings that are valid Ints and skip the rest:
/// ["1", "two", "3"] → 4. Hint: `compactMap`.
func sumOfValidNumbers(_ strings: [String]) -> Int {
    // SOLUTION-BEGIN
    return strings.compactMap { Int($0) }.reduce(0, +)
    // SOLUTION-END: return 0
}

struct PostalAddress {
    var street: String
    var city: String?
}

struct Contact {
    var name: String
    var address: PostalAddress?
}

/// 5. The contact's city, or "Unknown" when the address or city is missing.
/// Hint: optional chaining, `contact.address?.city`.
func cityName(of contact: Contact) -> String {
    // SOLUTION-BEGIN
    return contact.address?.city ?? "Unknown"
    // SOLUTION-END: return ""
}

/// 6. Divide, returning nil instead of crashing when `divisor` is 0.
func safeDivide(_ dividend: Int, by divisor: Int) -> Int? {
    // SOLUTION-BEGIN
    guard divisor != 0 else { return nil }
    return dividend / divisor
    // SOLUTION-END: return nil
}

/// 7. Unwrap every value, or return nil if any of them is nil.
/// [1, 2, 3] → [1, 2, 3];  [1, nil, 3] → nil.
func unwrapAll(_ values: [Int?]) -> [Int]? {
    // SOLUTION-BEGIN
    var result: [Int] = []
    for value in values {
        guard let value else { return nil }
        result.append(value)
    }
    return result
    // SOLUTION-END: return nil
}
