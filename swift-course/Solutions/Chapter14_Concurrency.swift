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
    // SOLUTION-BEGIN
    var total = 0
    for player in players {
        total += await fetchScore(for: player)
    }
    return total
    // SOLUTION-END: return 0
}

/// 2. Fetch two scores at the same time with `async let`.
func fetchBoth(_ first: String, _ second: String) async -> (Int, Int) {
    // SOLUTION-BEGIN
    async let a = fetchScore(for: first)
    async let b = fetchScore(for: second)
    return await (a, b)
    // SOLUTION-END: return (0, 0)
}

/// 3. Fetch any number of scores concurrently with a task group.
/// Return [player: score]. Hint: `withTaskGroup(of: (String, Int).self)`.
func fetchAllScores(_ players: [String]) async -> [String: Int] {
    // SOLUTION-BEGIN
    await withTaskGroup(of: (String, Int).self) { group in
        for player in players {
            group.addTask { (player, await fetchScore(for: player)) }
        }
        var scores: [String: Int] = [:]
        for await (player, score) in group {
            scores[player] = score
        }
        return scores
    }
    // SOLUTION-END: return [:]
}

/// 4. An actor protects its state from data races: only one task at a time
/// runs code inside it, so many concurrent deposits still add up exactly.
actor Vault {
    private(set) var balance = 0

    func deposit(_ amount: Int) {
        // SOLUTION-BEGIN
        balance += amount
        // SOLUTION-END:
    }

    /// Withdraw if there is enough money; return whether it worked.
    func withdraw(_ amount: Int) -> Bool {
        // SOLUTION-BEGIN
        guard amount <= balance else { return false }
        balance -= amount
        return true
        // SOLUTION-END: return false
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
    // SOLUTION-BEGIN
    var total = 0
    for number in numbers {
        try Task.checkCancellation()
        total += await slowDouble(number)
    }
    return total
    // SOLUTION-END: return 0
}

/// 6. A main-actor model — exactly the shape of a SwiftUI view model.
/// `refresh` loads every player's score (use `fetchAllScores`), stores them,
/// and keeps `isLoading` true only while loading.
@MainActor
final class ScoreboardModel {
    private(set) var scores: [String: Int] = [:]
    private(set) var isLoading = false

    var leader: String? {
        // SOLUTION-BEGIN
        return scores.max { $0.value == $1.value ? $0.key > $1.key : $0.value < $1.value }?.key
        // SOLUTION-END: return nil
    }

    func refresh(players: [String]) async {
        // SOLUTION-BEGIN
        isLoading = true
        defer { isLoading = false }
        scores = await fetchAllScores(players)
        // SOLUTION-END:
    }
}

/// 7. `Sendable`: values that are safe to pass between tasks. Structs made of
/// Sendable parts are Sendable. Make `PlayerRecord` Sendable and return the
/// records whose score is at least `minimum`, computed in a child task.
// SOLUTION-BEGIN
struct PlayerRecord: Sendable, Equatable {
// SOLUTION-END: struct PlayerRecord: Equatable {   // TODO: mark it Sendable
    var name: String
    var score: Int
}

func highScorers(_ records: [PlayerRecord], minimum: Int) async -> [PlayerRecord] {
    // SOLUTION-BEGIN
    let task = Task.detached { records.filter { $0.score >= minimum } }
    return await task.value
    // SOLUTION-END: return []
}
