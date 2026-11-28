import Testing
@testable import Exercises

@Suite("Chapter 09 — Enums")
struct Chapter09Tests {
    @Test func compass() {
        #expect(CompassPoint.north.opposite == .south)
        #expect(CompassPoint.east.opposite == .west)
        #expect(CompassPoint.north.turnedRight() == .east)
        #expect(CompassPoint.west.turnedRight() == .north)
        #expect(CompassPoint.allCases.count == 4)
    }

    @Test func coinsUseRawValues() {
        #expect(totalCents([.quarter, .dime, .penny, .penny]) == 37)
        #expect(Coin(rawValue: 5) == .nickel)
        #expect(Coin(rawValue: 3) == nil)
    }

    @Test func associatedValues() {
        #expect(Figure.rectangle(width: 2, height: 5).area == 10)
        #expect(Figure.triangle(base: 4, height: 3).area == 6)
        #expect(abs(Figure.circle(radius: 1).area - Double.pi) < 0.000_1)
    }

    @Test func loadState() {
        let loading: LoadState<[String]> = .loading
        let loaded: LoadState<[String]> = .loaded(["a"])
        let failed: LoadState<[String]> = .failed(message: "offline")
        #expect(loading.isLoading)
        #expect(!loaded.isLoading)
        #expect(loaded.value == ["a"])
        #expect(failed.value == nil)
    }

    @Test func trafficLightCycles() {
        var light = TrafficLight.red
        light.advance()
        #expect(light == .green)
        light.advance()
        #expect(light == .yellow)
        light.advance()
        #expect(light == .red)
    }

    @Test func evaluatesExpressions() {
        // (2 + 3) * -4
        let expression = Expression.multiply(.add(.number(2), .number(3)), .negate(.number(4)))
        #expect(expression.evaluate() == -20)
        #expect(Expression.number(7).evaluate() == 7)
    }

    @Test func parsesCommands() {
        #expect(Command.parse("move 5") == .move(steps: 5))
        #expect(Command.parse("turn north") == .turn(.north))
        #expect(Command.parse("stop") == .stop)
        #expect(Command.parse("move abc") == nil)
        #expect(Command.parse("turn up") == nil)
        #expect(Command.parse("dance") == nil)
    }
}
