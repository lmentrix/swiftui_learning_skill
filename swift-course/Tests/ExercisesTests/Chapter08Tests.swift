import Testing
@testable import Exercises

@Suite("Chapter 08 — Structs and classes")
struct Chapter08Tests {
    @Test func rectangleComputedProperties() {
        let rect = Rectangle(width: 3, height: 4)
        #expect(rect.area == 12)
        #expect(rect.perimeter == 14)
        #expect(!rect.isSquare)
        #expect(Rectangle(width: 2, height: 2).isSquare)
    }

    @Test func scaledReturnsCopyScaleMutates() {
        var rect = Rectangle(width: 1, height: 2)
        let bigger = rect.scaled(by: 3)
        #expect(bigger == Rectangle(width: 3, height: 6))
        #expect(rect == Rectangle(width: 1, height: 2))
        rect.scale(by: 2)
        #expect(rect == Rectangle(width: 2, height: 4))
    }

    @Test func structsAreCopied() {
        let original = Rectangle(width: 1, height: 1)
        var copy = original
        copy.width = 10
        #expect(original.width == 1)
    }

    @Test func getterAndSetter() {
        var temperature = Temperature(celsius: 100)
        #expect(temperature.fahrenheit == 212)
        temperature.fahrenheit = 32
        #expect(temperature.celsius == 0)
    }

    @Test func bankAccountRules() {
        let account = BankAccount(owner: "Ada", initialDeposit: 100)
        #expect(account.transactionCount == 0)
        account.deposit(50)
        account.deposit(-10)
        #expect(account.balance == 150)
        #expect(account.withdraw(30))
        #expect(!account.withdraw(1_000))
        #expect(!account.withdraw(0))
        #expect(account.balance == 120)
        #expect(account.transactionCount == 2)
    }

    @Test func classesAreShared() {
        let account = BankAccount(owner: "Ada")
        let sameAccount = account
        sameAccount.deposit(10)
        #expect(account.balance == 10)
    }

    @Test func overridesArePolymorphic() {
        let shapes: [Shape] = [Circle(radius: 1), Square(side: 3)]
        #expect(shapes.map(\.name) == ["circle", "square"])
        #expect(shapes.map { $0.summary() } == ["circle with area 3.14", "square with area 9.0"])
    }

    @Test func failableInitializer() {
        #expect(EmailAddress("ada@example.com")?.value == "ada@example.com")
        #expect(EmailAddress("ada.example.com") == nil)
        #expect(EmailAddress("ada@example") == nil)
        #expect(EmailAddress("@example.com") == nil)
        #expect(EmailAddress("a@b@c.com") == nil)
    }
}
