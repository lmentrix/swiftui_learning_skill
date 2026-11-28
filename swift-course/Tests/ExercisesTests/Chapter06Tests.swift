import Testing
@testable import Exercises

@Suite("Chapter 06 — Functions")
struct Chapter06Tests {
    @Test func defaultParameter() {
        #expect(greet("Ada") == "Hello, Ada!")
        #expect(greet("Ada", greeting: "Hi") == "Hi, Ada!")
    }

    @Test func variadicSum() {
        #expect(sum(1, 2, 3) == 6)
        #expect(sum() == 0)
    }

    @Test func inoutDoubles() {
        var values = [1, 2, 3]
        doubleInPlace(&values)
        #expect(values == [2, 4, 6])
    }

    @Test func functionsAsArguments() {
        #expect(applyTwice({ $0 + 3 }, to: 1) == 7)
        #expect(applyTwice({ $0 * $0 }, to: 3) == 81)
    }

    @Test func functionsAsReturnValues() {
        let triple = makeMultiplier(3)
        #expect(triple(5) == 15)
        #expect(makeMultiplier(0)(9) == 0)
    }

    @Test func recursion() {
        #expect(factorial(0) == 1)
        #expect(factorial(5) == 120)
        #expect(factorial(10) == 3_628_800)
    }

    @Test func composition() {
        let addOneThenDouble = compose({ $0 + 1 }, then: { $0 * 2 })
        #expect(addOneThenDouble(3) == 8)
    }

    @Test func minAndMax() {
        let result = minMax([3, -1, 7, 2])
        #expect(result?.min == -1 && result?.max == 7)
        #expect(minMax([]) == nil)
    }
}
