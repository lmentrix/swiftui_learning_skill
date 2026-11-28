# 14 · Concurrency: async/await, tasks, actors

**Exercises:** `Sources/Exercises/Chapter14_Concurrency.swift` · **Check:** `swift test --filter Chapter14`

## Why
Apps wait constantly: for the network, the disk, the user. Swift's structured
concurrency lets you write waiting code that reads top-to-bottom, run work in
parallel safely, and have the compiler (in Swift 6) **prove** you have no data
races.

## Mental model
- `async` marks a function that can **pause** (suspend) without blocking the thread.
- `await` marks each point where that pause may happen.
- A `Task` is a unit of async work. Child tasks (`async let`, task groups) can't
  outlive their parent, which is what makes concurrency "structured".
- An **actor** is like a class with a bouncer: only one task at a time runs
  inside it, so its state can't be corrupted.
- `@MainActor` is the actor for the main thread. All UI code lives there.
- `Sendable` marks values that are safe to share between concurrent code.

```
sequential:   ─fetch A─▶─fetch B─▶           (await, await)
async let:    ─fetch A─▶
              ─fetch B─▶  then combine        (both at once)
task group:   ─A─▶ ─B─▶ ─C─▶ … N tasks        (dynamic count)
```

## The essentials

```swift
func fetchTemperature(city: String) async throws -> Double {
    try await Task.sleep(for: .milliseconds(100))   // pretend network
    return 21.5
}

// Sequential
func report() async throws -> String {
    let paris = try await fetchTemperature(city: "Paris")
    let tokyo = try await fetchTemperature(city: "Tokyo")
    return "\(paris) / \(tokyo)"
}

// Parallel with async let
func fastReport() async throws -> String {
    async let paris = fetchTemperature(city: "Paris")
    async let tokyo = fetchTemperature(city: "Tokyo")
    return try await "\(paris) / \(tokyo)"
}

// Parallel over a dynamic list
func temperatures(for cities: [String]) async throws -> [String: Double] {
    try await withThrowingTaskGroup(of: (String, Double).self) { group in
        for city in cities {
            group.addTask { (city, try await fetchTemperature(city: city)) }
        }
        var result: [String: Double] = [:]
        for try await (city, value) in group { result[city] = value }
        return result
    }
}

// Actors protect mutable state
actor Counter {
    private var value = 0
    func increment() -> Int { value += 1; return value }
}
let counter = Counter()
// From outside, every call is `await counter.increment()`

// Cancellation is cooperative: check for it in long work
func crunch(_ items: [Int]) async throws -> Int {
    var total = 0
    for item in items {
        try Task.checkCancellation()        // throws CancellationError
        total += item
    }
    return total
}

// Main actor: where UI state lives (SwiftUI view models look like this)
@MainActor
final class WeatherModel {
    private(set) var text = "…"
    func load() async {
        text = (try? await report()) ?? "Failed"
    }
}

// Starting async work from synchronous code
Task { await WeatherModel().load() }
```

**Swift 6.2 / Xcode 26 note:** new app projects make `MainActor` the default
isolation, and a `nonisolated async` function runs on the caller's actor unless
you mark it `@concurrent` to move it off. In SwiftUI, prefer the `.task { }`
modifier over `Task { }`: it's cancelled automatically when the view disappears.

## Predict
`fastReport()` awaits two 100 ms calls. Roughly how long does it take? And `report()`?

## Common mistakes
- Blocking the main actor with heavy synchronous work (a big JSON parse, image
  processing). `await` doesn't help with CPU work; move it off the main actor.
- Ignoring cancellation in long loops.
- Sharing a non-`Sendable` class between tasks. Swift 6 will refuse to compile it,
  so make it an actor, make it `@MainActor`, or use value types.

## Exercises
Sequential awaits, `async let`, a task group, an actor that stays exact under
1,000 concurrent deposits, cooperative cancellation, a `@MainActor` model, and
`Sendable` with a detached task. ★ 1–2 · ★★ 3–4, 6 · ★★★ 5, 7

## Check yourself
1. What's the difference between `async let` and a task group?
2. What problem does an actor solve?
3. Why must UI updates happen on the main actor?

<details><summary>Answers</summary>

1. `async let` is for a fixed number of concurrent calls known in advance; task
   groups handle a dynamic number.
2. Data races. It serializes access to its mutable state.
3. UIKit and SwiftUI aren't thread-safe; the UI is drawn on the main thread.
4. (Predict) About 100 ms for `fastReport()` (in parallel), about 200 ms for
   `report()` (in sequence).
</details>

**Read more:** The Swift Programming Language: "Concurrency"; swift.org "Migrating to Swift 6".
