// Chapter 02 — Strings and characters
// Lesson: Lessons/02-strings.md      Tests: swift test --filter Chapter02

/// 1. Build "Hi Ada, you are 36." with string interpolation.
func greeting(for name: String, age: Int) -> String {
    // SOLUTION-BEGIN
    return "Hi \(name), you are \(age)."
    // SOLUTION-END: return ""
}

/// 2. True if `text` reads the same backwards, ignoring case and anything
/// that is not a letter: "A man, a plan, a canal: Panama" → true.
func isPalindrome(_ text: String) -> Bool {
    // SOLUTION-BEGIN
    let letters = text.lowercased().filter(\.isLetter)
    return letters == String(letters.reversed())
    // SOLUTION-END: return false
}

/// 3. Count the vowels (a, e, i, o, u, either case).
func vowelCount(in text: String) -> Int {
    // SOLUTION-BEGIN
    let vowels: Set<Character> = ["a", "e", "i", "o", "u"]
    return text.lowercased().filter { vowels.contains($0) }.count
    // SOLUTION-END: return 0
}

/// 4. Initials, uppercased: "grace brewster hopper" → "GBH".
func initials(of fullName: String) -> String {
    // SOLUTION-BEGIN
    let words = fullName.split(separator: " ")
    return String(words.compactMap(\.first)).uppercased()
    // SOLUTION-END: return ""
}

/// 5. Reverse the order of words: "hello swift world" → "world swift hello".
func reverseWords(_ sentence: String) -> String {
    // SOLUTION-BEGIN
    return sentence.split(separator: " ").reversed().joined(separator: " ")
    // SOLUTION-END: return sentence
}

/// 6. How often each character appears: "aab" → ["a": 2, "b": 1].
func characterFrequency(_ text: String) -> [Character: Int] {
    // SOLUTION-BEGIN
    var counts: [Character: Int] = [:]
    for character in text {
        counts[character, default: 0] += 1
    }
    return counts
    // SOLUTION-END: return [:]
}

/// 7. Caesar cipher: shift each ASCII letter by `shift` places, wrapping around
/// and keeping case. Leave everything else unchanged. ("abz", 1) → "bca".
func caesarShift(_ text: String, by shift: Int) -> String {
    // SOLUTION-BEGIN
    func rotate(_ scalar: Unicode.Scalar, base: Unicode.Scalar) -> Character {
        let offset = Int(scalar.value - base.value)
        let shifted = ((offset + shift) % 26 + 26) % 26
        return Character(Unicode.Scalar(base.value + UInt32(shifted))!)
    }
    var result = ""
    for scalar in text.unicodeScalars {
        switch scalar {
        case "a"..."z": result.append(rotate(scalar, base: "a"))
        case "A"..."Z": result.append(rotate(scalar, base: "A"))
        default: result.unicodeScalars.append(scalar)
        }
    }
    return result
    // SOLUTION-END: return text
}

/// 8. Return how many Characters the string has, and how many UTF-8 bytes.
/// "café" → (4, 5) because "é" takes two bytes. "👍🏽" → (1, 8).
func lengths(of text: String) -> (characters: Int, utf8Bytes: Int) {
    // SOLUTION-BEGIN
    return (text.count, text.utf8.count)
    // SOLUTION-END: return (0, 0)
}
