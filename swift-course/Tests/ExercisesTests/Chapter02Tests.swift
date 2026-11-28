import Testing
@testable import Exercises

@Suite("Chapter 02 — Strings")
struct Chapter02Tests {
    @Test func greetingUsesInterpolation() {
        #expect(greeting(for: "Ada", age: 36) == "Hi Ada, you are 36.")
    }

    @Test func palindromes() {
        #expect(isPalindrome("racecar"))
        #expect(isPalindrome("A man, a plan, a canal: Panama"))
        #expect(!isPalindrome("swift"))
    }

    @Test func countsVowels() {
        #expect(vowelCount(in: "Hello World") == 3)
        #expect(vowelCount(in: "AEIOU") == 5)
        #expect(vowelCount(in: "rhythm") == 0)
    }

    @Test func makesInitials() {
        #expect(initials(of: "grace brewster hopper") == "GBH")
        #expect(initials(of: "Ada") == "A")
    }

    @Test func reversesWords() {
        #expect(reverseWords("hello swift world") == "world swift hello")
        #expect(reverseWords("one") == "one")
    }

    @Test func countsCharacters() {
        #expect(characterFrequency("aab") == ["a": 2, "b": 1])
        #expect(characterFrequency("") == [:])
    }

    @Test func caesarCipher() {
        #expect(caesarShift("abz", by: 1) == "bca")
        #expect(caesarShift("Hello, World!", by: 3) == "Khoor, Zruog!")
        #expect(caesarShift("bca", by: -1) == "abz")
        #expect(caesarShift("abc", by: 26) == "abc")
    }

    @Test func charactersAreNotBytes() {
        let cafe = lengths(of: "café")
        #expect(cafe.characters == 4 && cafe.utf8Bytes == 5)
        let thumb = lengths(of: "👍🏽")
        #expect(thumb.characters == 1 && thumb.utf8Bytes == 8)
    }
}
