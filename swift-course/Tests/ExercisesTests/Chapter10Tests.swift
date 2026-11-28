import Testing
@testable import Exercises

@Suite("Chapter 10 — Protocols and extensions")
struct Chapter10Tests {
    @Test func protocolWithDefaultImplementation() {
        let book = Book(title: "Dune", author: "Frank Herbert")
        #expect(book.summary == "Dune by Frank Herbert")
        #expect(book.shout() == "DUNE BY FRANK HERBERT!")
    }

    @Test func versionComparableAndPrintable() {
        #expect(Version(1, 2, 3).description == "1.2.3")
        #expect("\(Version(2, 0, 0))" == "2.0.0")
        #expect(Version(1, 2, 3) < Version(1, 10, 0))
        #expect(Version(2, 0, 0) > Version(1, 99, 99))
        #expect([Version(1, 0, 1), Version(0, 9, 0)].max() == Version(1, 0, 1))
    }

    @Test func versionParsing() {
        #expect(Version("10.4.1") == Version(10, 4, 1))
        #expect(Version("1.2") == nil)
        #expect(Version("1.x.3") == nil)
    }

    @Test func intExtensions() {
        #expect(1234.digits == [1, 2, 3, 4])
        #expect(0.digits == [0])
        #expect((-56).digits == [5, 6])
        #expect((1...20).filter(\.isPrime) == [2, 3, 5, 7, 11, 13, 17, 19])
    }

    @Test func constrainedExtension() {
        #expect([1, 2, 3, 4].average == 2.5)
        #expect([Int]().average == nil)
    }

    @Test func safeSubscript() {
        let numbers = [10, 20, 30]
        #expect(numbers[safe: 1] == 20)
        #expect(numbers[safe: 5] == nil)
    }

    @Test func protocolComposition() {
        #expect(introduce(Student(name: "Ada", age: 36)) == "Ada is 36")
    }

    @Test func synthesizedHashable() {
        let points = [GridPoint(x: 1, y: 2), GridPoint(x: 1, y: 2), GridPoint(x: 0, y: 0)]
        #expect(distinctCount(points) == 2)
    }
}
