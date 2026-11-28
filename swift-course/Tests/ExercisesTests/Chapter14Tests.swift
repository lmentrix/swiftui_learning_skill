import Testing
@testable import Exercises

@Suite("Chapter 14 — Concurrency")
struct Chapter14Tests {
    @Test func awaitsInSequence() async {
        #expect(await totalScore(for: ["ab", "abc"]) == 50)
        #expect(await totalScore(for: []) == 0)
    }

    @Test func asyncLet() async {
        let (first, second) = await fetchBoth("ada", "grace")
        #expect(first == 30 && second == 50)
    }

    @Test func taskGroup() async {
        let scores = await fetchAllScores(["ada", "lin", "grace"])
        #expect(scores == ["ada": 30, "lin": 30, "grace": 50])
    }

    @Test func actorSerializesAccess() async {
        let vault = Vault()
        await withTaskGroup(of: Void.self) { group in
            for _ in 0..<1_000 {
                group.addTask { await vault.deposit(1) }
            }
        }
        #expect(await vault.balance == 1_000)
        #expect(await vault.withdraw(400))
        #expect(await !vault.withdraw(601))
        #expect(await vault.balance == 600)
    }

    @Test func finishesWhenNotCancelled() async throws {
        #expect(try await sumOfDoubles([1, 2, 3]) == 12)
    }

    @Test func stopsWhenCancelled() async {
        let task = Task { try await sumOfDoubles(Array(1...200)) }
        task.cancel()
        await #expect(throws: CancellationError.self) { try await task.value }
    }

    @MainActor
    @Test func mainActorModel() async {
        let model = ScoreboardModel()
        #expect(model.leader == nil)
        await model.refresh(players: ["ada", "grace", "lin"])
        #expect(!model.isLoading)
        #expect(model.scores.count == 3)
        #expect(model.leader == "grace")
    }

    @Test func sendableValuesCrossTasks() async {
        let records = [PlayerRecord(name: "a", score: 5), PlayerRecord(name: "b", score: 15)]
        #expect(await highScorers(records, minimum: 10) == [PlayerRecord(name: "b", score: 15)])
    }
}
