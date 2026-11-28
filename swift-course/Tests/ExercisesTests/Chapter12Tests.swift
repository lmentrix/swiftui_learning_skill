import Testing
@testable import Exercises

@Suite("Chapter 12 — Error handling")
struct Chapter12Tests {
    @Test func validPasswordIsReturned() throws {
        #expect(try validatePassword("swift2026") == "swift2026")
    }

    @Test func passwordErrorsInOrder() {
        #expect(throws: PasswordError.empty) { try validatePassword("") }
        #expect(throws: PasswordError.tooShort(minimum: 8)) { try validatePassword("abc1") }
        #expect(throws: PasswordError.missingDigit) { try validatePassword("abcdefgh") }
    }

    @Test func vendingMachineSells() throws {
        var machine = VendingMachine(stock: ["chips": 1], prices: ["chips": 150])
        #expect(try machine.vend("chips", payment: 200) == 50)
        #expect(machine.stock["chips"] == 0)
    }

    @Test func vendingMachineErrors() {
        var machine = VendingMachine(stock: ["chips": 1, "gum": 0], prices: ["chips": 150, "gum": 50])
        #expect(throws: VendingError.unknownItem) { try machine.vend("soda", payment: 500) }
        #expect(throws: VendingError.outOfStock) { try machine.vend("gum", payment: 500) }
        #expect(throws: VendingError.insufficientFunds(needed: 50)) { try machine.vend("chips", payment: 100) }
        #expect(machine.stock["chips"] == 1)
    }

    @Test func resultType() {
        #expect(parseNumbers("1, 2,3") == .success([1, 2, 3]))
        #expect(parseNumbers("") == .success([]))
        #expect(parseNumbers("1,x,3") == .failure(.invalidNumber("x")))
    }

    @Test func tryOptional() {
        #expect(firstValidPassword(["short", "nodigitshere", "good1234"]) == "good1234")
        #expect(firstValidPassword(["bad"]) == nil)
    }

    @Test func deferRunsOnSuccess() throws {
        var log: [String] = []
        try runSteps(["open", "write"], log: &log)
        #expect(log == ["open", "write", "cleanup"])
    }

    @Test func deferRunsOnFailure() {
        var log: [String] = []
        #expect(throws: StepFailed.self) { try runSteps(["open", "fail", "write"], log: &log) }
        #expect(log == ["open", "cleanup"])
    }
}
