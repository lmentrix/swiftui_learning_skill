// Chapter 04 — Collections: Array, Dictionary, Set, map/filter/reduce
// Lesson: Lessons/04-collections.md      Tests: swift test --filter Chapter04

/// 1. Only the even numbers, in order. Hint: `filter`.
func evens(in numbers: [Int]) -> [Int] {
    // SOLUTION-BEGIN
    return numbers.filter { $0 % 2 == 0 }
    // SOLUTION-END: return []
}

/// 2. Each number squared. Hint: `map`.
func squares(of numbers: [Int]) -> [Int] {
    // SOLUTION-BEGIN
    return numbers.map { $0 * $0 }
    // SOLUTION-END: return []
}

/// 3. The sum of all numbers. Hint: `reduce`.
func total(of numbers: [Int]) -> Int {
    // SOLUTION-BEGIN
    return numbers.reduce(0, +)
    // SOLUTION-END: return 0
}

/// 4. Remove duplicates and sort ascending: [3, 1, 3, 2] → [1, 2, 3].
func uniqueSorted(_ numbers: [Int]) -> [Int] {
    // SOLUTION-BEGIN
    return Set(numbers).sorted()
    // SOLUTION-END: return numbers
}

/// 5. Count each word, case-insensitively, splitting on spaces:
/// "the cat the" → ["the": 2, "cat": 1].
func wordCounts(in text: String) -> [String: Int] {
    // SOLUTION-BEGIN
    var counts: [String: Int] = [:]
    for word in text.lowercased().split(separator: " ") {
        counts[String(word), default: 0] += 1
    }
    return counts
    // SOLUTION-END: return [:]
}

/// 6. Group words by their first character:
/// ["apple", "avocado", "banana"] → ["a": ["apple", "avocado"], "b": ["banana"]].
/// Skip empty strings. Hint: `Dictionary(grouping:by:)`.
func groupByFirstLetter(_ words: [String]) -> [Character: [String]] {
    // SOLUTION-BEGIN
    let nonEmpty = words.filter { !$0.isEmpty }
    return Dictionary(grouping: nonEmpty) { $0.first! }
    // SOLUTION-END: return [:]
}

/// 7. The numbers that appear in both arrays.
func commonElements(_ a: [Int], _ b: [Int]) -> Set<Int> {
    // SOLUTION-BEGIN
    return Set(a).intersection(b)
    // SOLUTION-END: return []
}

/// 8. The name with the highest score, or nil for an empty dictionary.
/// If two players tie, return the name that comes first alphabetically.
func topScorer(_ scores: [String: Int]) -> String? {
    // SOLUTION-BEGIN
    return scores.max { lhs, rhs in
        lhs.value == rhs.value ? lhs.key > rhs.key : lhs.value < rhs.value
    }?.key
    // SOLUTION-END: return nil
}

/// 9. Split into chunks of `size`; the last chunk may be shorter.
/// ([1, 2, 3, 4, 5], 2) → [[1, 2], [3, 4], [5]].
func chunked(_ numbers: [Int], size: Int) -> [[Int]] {
    // SOLUTION-BEGIN
    return stride(from: 0, to: numbers.count, by: size).map {
        Array(numbers[$0..<min($0 + size, numbers.count)])
    }
    // SOLUTION-END: return []
}

/// 10. Rotate right by `k` places: ([1, 2, 3, 4, 5], 2) → [4, 5, 1, 2, 3].
/// `k` may be larger than the array; an empty array stays empty.
func rotate(_ numbers: [Int], by k: Int) -> [Int] {
    // SOLUTION-BEGIN
    guard !numbers.isEmpty else { return [] }
    let shift = k % numbers.count
    return Array(numbers.suffix(shift) + numbers.dropLast(shift))
    // SOLUTION-END: return numbers
}
