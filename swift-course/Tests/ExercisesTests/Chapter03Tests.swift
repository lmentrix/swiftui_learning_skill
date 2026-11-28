import Testing
@testable import Exercises

@Suite("Chapter 03 — Optionals")
struct Chapter03Tests {
    @Test func parsesAges() {
        #expect(parseAge("42") == 42)
        #expect(parseAge("0") == 0)
        #expect(parseAge("abc") == nil)
        #expect(parseAge("-1") == nil)
        #expect(parseAge("200") == nil)
    }

    @Test func nilCoalescing() {
        #expect(displayName(nickname: "Gracie", fullName: "Grace Hopper") == "Gracie")
        #expect(displayName(nickname: nil, fullName: "Grace Hopper") == "Grace Hopper")
    }

    @Test func findsFirstLongWord() {
        #expect(firstLongWord(in: ["a", "swift", "language"], minLength: 5) == "swift")
        #expect(firstLongWord(in: ["a", "bc"], minLength: 5) == nil)
    }

    @Test func sumsOnlyValidNumbers() {
        #expect(sumOfValidNumbers(["1", "two", "3"]) == 4)
        #expect(sumOfValidNumbers([]) == 0)
    }

    @Test func optionalChaining() {
        let full = Contact(name: "Ada", address: PostalAddress(street: "1 Loop", city: "London"))
        let noCity = Contact(name: "Alan", address: PostalAddress(street: "2 Loop", city: nil))
        let noAddress = Contact(name: "Grace", address: nil)
        #expect(cityName(of: full) == "London")
        #expect(cityName(of: noCity) == "Unknown")
        #expect(cityName(of: noAddress) == "Unknown")
    }

    @Test func safeDivision() {
        #expect(safeDivide(10, by: 2) == 5)
        #expect(safeDivide(1, by: 0) == nil)
    }

    @Test func unwrapsAllOrNothing() {
        #expect(unwrapAll([1, 2, 3]) == [1, 2, 3])
        #expect(unwrapAll([1, nil, 3]) == nil)
        #expect(unwrapAll([]) == [])
    }
}
