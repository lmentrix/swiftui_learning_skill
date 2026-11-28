import Testing
@testable import Exercises

@Suite("Chapter 01 — Basics")
struct Chapter01Tests {
    @Test func secondsInHours() {
        #expect(secondsIn(hours: 1) == 3_600)
        #expect(secondsIn(hours: 24) == 86_400)
        #expect(secondsIn(hours: 0) == 0)
    }

    @Test func celsiusToFahrenheitConverts() {
        #expect(celsiusToFahrenheit(0) == 32)
        #expect(celsiusToFahrenheit(100) == 212)
        #expect(celsiusToFahrenheit(-40) == -40)
    }

    @Test func isEvenWorksForNegativeNumbersToo() {
        #expect(isEven(4))
        #expect(!isEven(7))
        #expect(isEven(0))
        #expect(isEven(-2))
    }

    @Test func swapPairSwaps() {
        let swapped = swapPair((1, 2))
        #expect(swapped.0 == 2 && swapped.1 == 1)
    }

    @Test func integerDivisionReturnsNamedTuple() {
        let result = integerDivision(17, by: 5)
        #expect(result.quotient == 3)
        #expect(result.remainder == 2)
    }

    @Test func clampKeepsValueInRange() {
        #expect(clamp(15, lower: 0, upper: 10) == 10)
        #expect(clamp(-3, lower: 0, upper: 10) == 0)
        #expect(clamp(5, lower: 0, upper: 10) == 5)
    }

    @Test func averageIsNotIntegerDivision() {
        #expect(average(of: 3, 4) == 3.5)
        #expect(average(of: 10, 10) == 10)
    }

    @Test func overflowDetection() {
        #expect(wouldOverflow(100, 100))
        #expect(!wouldOverflow(100, 27))
        #expect(wouldOverflow(-100, -29))
    }
}
