// Chapter 04 — Collections: Array, Dictionary, Set, map/filter/reduce
// Lesson: Lessons/04-collections.md      Tests: swift test --filter Chapter04

/// 1. Only the even numbers, in order. Hint: `filter`.
func evens(in numbers: [Int]) -> [Int] {
    // TODO: write your code here
    return []
}

/// 2. Each number squared. Hint: `map`.
func squares(of numbers: [Int]) -> [Int] {
    // TODO: write your code here
    return []
}

/// 3. The sum of all numbers. Hint: `reduce`.
func total(of numbers: [Int]) -> Int {
    // TODO: write your code here
    return 0
}

/// 4. Remove duplicates and sort ascending: [3, 1, 3, 2] → [1, 2, 3].
func uniqueSorted(_ numbers: [Int]) -> [Int] {
    // TODO: write your code here
    return numbers
}

/// 5. Count each word, case-insensitively, splitting on spaces:
/// "the cat the" → ["the": 2, "cat": 1].
func wordCounts(in text: String) -> [String: Int] {
    // TODO: write your code here
    return [:]
}

/// 6. Group words by their first character:
/// ["apple", "avocado", "banana"] → ["a": ["apple", "avocado"], "b": ["banana"]].
/// Skip empty strings. Hint: `Dictionary(grouping:by:)`.
func groupByFirstLetter(_ words: [String]) -> [Character: [String]] {
    // TODO: write your code here
    return [:]
}

/// 7. The numbers that appear in both arrays.
func commonElements(_ a: [Int], _ b: [Int]) -> Set<Int> {
    // TODO: write your code here
    return []
}

/// 8. The name with the highest score, or nil for an empty dictionary.
/// If two players tie, return the name that comes first alphabetically.
func topScorer(_ scores: [String: Int]) -> String? {
    // TODO: write your code here
    return nil
}

/// 9. Split into chunks of `size`; the last chunk may be shorter.
/// ([1, 2, 3, 4, 5], 2) → [[1, 2], [3, 4], [5]].
func chunked(_ numbers: [Int], size: Int) -> [[Int]] {
    // TODO: write your code here
    return []
}

/// 10. Rotate right by `k` places: ([1, 2, 3, 4, 5], 2) → [4, 5, 1, 2, 3].
/// `k` may be larger than the array; an empty array stays empty.
func rotate(_ numbers: [Int], by k: Int) -> [Int] {
    // TODO: write your code here
    return numbers
}
