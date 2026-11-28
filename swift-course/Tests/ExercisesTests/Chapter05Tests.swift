import Testing
@testable import Exercises

@Suite("Chapter 05 — Control flow")
struct Chapter05Tests {
    @Test func fizzBuzzToFifteen() {
        let result = fizzBuzz(upTo: 15)
        #expect(result.count == 15)
        #expect(result.prefix(5) == ["1", "2", "Fizz", "4", "Buzz"])
        #expect(result.last == "FizzBuzz")
        #expect(fizzBuzz(upTo: 0) == [])
    }

    @Test(arguments: [(95, "A"), (90, "A"), (89, "B"), (75, "C"), (60, "D"), (0, "F"), (101, "Invalid"), (-5, "Invalid")])
    func letterGrades(score: Int, expected: String) {
        #expect(letterGrade(for: score) == expected)
    }

    @Test func describesPoints() {
        #expect(describe(point: (0, 0)) == "origin")
        #expect(describe(point: (4, 0)) == "on the x-axis")
        #expect(describe(point: (0, -2)) == "on the y-axis")
        #expect(describe(point: (3, 3)) == "on the diagonal")
        #expect(describe(point: (1, 2)) == "elsewhere")
    }

    @Test func collatz() {
        #expect(collatzSteps(1) == 0)
        #expect(collatzSteps(6) == 8)
        #expect(collatzSteps(27) == 111)
    }

    @Test func findsInGrid() {
        let grid = [[1, 2, 3], [4, 5, 6], [7, 5, 9]]
        let found = position(of: 5, in: grid)
        #expect(found?.row == 1 && found?.column == 1)
        #expect(position(of: 42, in: grid) == nil)
    }

    @Test func classifiesTypes() {
        #expect(classify(3) == "Int")
        #expect(classify(3.5) == "Double")
        #expect(classify("hi") == "String")
        #expect(classify([1, 2]) == "Array of Int")
        #expect(classify(true) == "Something else")
    }

    @Test func leapYears() {
        #expect(isLeapYear(2024))
        #expect(!isLeapYear(2026))
        #expect(!isLeapYear(1900))
        #expect(isLeapYear(2000))
    }
}
