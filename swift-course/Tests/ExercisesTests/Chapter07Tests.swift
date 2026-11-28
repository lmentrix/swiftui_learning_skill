import Testing
@testable import Exercises

@Suite("Chapter 07 — Closures")
struct Chapter07Tests {
    @Test func sortsByLengthThenAlphabetically() {
        #expect(sortedByLength(["pear", "fig", "apple", "kiwi"]) == ["fig", "kiwi", "pear", "apple"])
    }

    @Test func countersCaptureTheirOwnState() {
        let first = makeCounter()
        let second = makeCounter()
        #expect(first() == 1)
        #expect(first() == 2)
        #expect(second() == 1)
        #expect(first() == 3)
    }

    @Test func pipelineRunsInOrder() {
        #expect(runPipeline(2, [{ $0 + 1 }, { $0 * 10 }]) == 30)
        #expect(runPipeline(2, [{ $0 * 10 }, { $0 + 1 }]) == 21)
        #expect(runPipeline(5, []) == 5)
    }

    @Test func escapingHandlersAreStoredAndCalled() {
        let button = TapButton(title: "Save")
        var received: [String] = []
        button.onTap { received.append("first: \($0)") }
        button.onTap { received.append("second: \($0)") }
        button.tap()
        button.tap()
        #expect(received == ["first: Save", "second: Save", "first: Save", "second: Save"])
    }

    @Test func autoclosureSkipsWorkWhenDisabled() {
        var evaluations = 0
        func expensive() -> String {
            evaluations += 1
            return "report"
        }
        #expect(logMessage(enabled: false, expensive()) == nil)
        #expect(evaluations == 0)
        #expect(logMessage(enabled: true, expensive()) == "report")
        #expect(evaluations == 1)
    }

    @Test func memoizeComputesEachInputOnce() {
        var calls = 0
        let slowSquare = memoize { value in
            calls += 1
            return value * value
        }
        #expect(slowSquare(4) == 16)
        #expect(slowSquare(4) == 16)
        #expect(slowSquare(5) == 25)
        #expect(calls == 2)
    }

    @Test func filtersAndMapsPeople() {
        let people = [(name: "Ada", age: 36), (name: "Tim", age: 12), (name: "Lin", age: 18)]
        #expect(adultNames(people) == ["ADA", "LIN"])
    }
}
