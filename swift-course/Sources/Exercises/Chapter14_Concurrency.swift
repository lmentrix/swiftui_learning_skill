// Chapter 14 — Concurrency: async/await, async let, task groups, actors
// Lesson: Lessons/14-concurrency.md      Tests: swift test --filter Chapter14

/// Given: pretends to fetch a score over the network (takes ~10 ms).
/// The score is the number of characters in the name, times 10.
func fetchScore(for player: String) async -> Int {
    try? await Task.sleep(for: .milliseconds(10))
    return player.count * 10
}

/// 1. Await calls one after another and add up the scores.
func totalScore(for players: [String]) async -> Int {
    // TODO: write your code here
    return 0
}

/// 2. Fetch two scores at the same time with `async let`.
func fetchBoth(_ first: String, _ second: String) async -> (Int, Int) {
    // TODO: write your code here
    return (0, 0)
}

/// 3. Fetch any number of scores concurrently with a task group.
/// Return [player: score]. Hint: `withTaskGroup(of: (String, Int).self)`.
func fetchAllScores(_ players: [String]) async -> [String: Int] {
    // TODO: write your code here
    return [:]
}

/// 4. An actor protects its state from data races: only one task at a time
/// runs code inside it, so many concurrent deposits still add up exactly.
actor Vault {
    private(set) var balance = 0

    func deposit(_ amount: Int) {
        // TODO: write your code here
    }

    /// Withdraw if there is enough money; return whether it worked.
    func withdraw(_ amount: Int) -> Bool {
        // TODO: write your code here
        return false
    }
}

/// Given: slow work that ignores cancellation on its own.
func slowDouble(_ value: Int) async -> Int {
    try? await Task.sleep(for: .milliseconds(5))
    return value * 2
}

/// 5. Cooperative cancellation: add up `slowDouble` of each number, but
/// stop by throwing `CancellationError` as soon as the task is cancelled.
/// Hint: `try Task.checkCancellation()` before each step.
func sumOfDoubles(_ numbers: [Int]) async throws -> Int {
    // TODO: write your code here
    return 0
}

/// 6. A main-actor model — exactly the shape of a SwiftUI view model.
/// `refresh` loads every player's score (use `fetchAllScores`), stores them,
/// and keeps `isLoading` true only while loading.
@MainActor
final class ScoreboardModel {
    private(set) var scores: [String: Int] = [:]
    private(set) var isLoading = false

    var leader: String? {
        // TODO: write your code here
        return nil
    }

    func refresh(players: [String]) async {
        // TODO: write your code here
    }
}

/// 7. `Sendable`: values that are safe to pass between tasks. Structs made of
/// Sendable parts are Sendable. Make `PlayerRecord` Sendable and return the
/// records whose score is at least `minimum`, computed in a child task.
struct PlayerRecord: Equatable {   // TODO: mark it Sendable
    var name: String
    var score: Int
}

func highScorers(_ records: [PlayerRecord], minimum: Int) async -> [PlayerRecord] {
    // TODO: write your code here
    return []
}
