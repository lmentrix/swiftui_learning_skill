# 12 · Error handling

**Exercises:** `Sources/Exercises/Chapter12_Errors.swift` · **Check:** `swift test --filter Chapter12`

## Why
Networks drop, files go missing, users type nonsense. Swift makes failure
explicit: a function that can fail says `throws`, and callers must acknowledge
it with `try`. There are no surprise exceptions.

## Mental model
```
func load() throws -> Data          ← "may fail"
let data = try load()               ← "I know; pass any error up"
do { try load() } catch { ... }     ← "I'll handle it here"
try? load()                         ← "turn failure into nil"
try! load()                         ← "crash if it fails" (rarely right)
```

Errors are ordinary values, usually enums that conform to `Error`.

## The essentials

```swift
enum LoginError: Error {
    case emptyUsername
    case wrongPassword(attemptsLeft: Int)
}

func login(user: String, password: String) throws -> String {
    guard !user.isEmpty else { throw LoginError.emptyUsername }
    guard password == "swift" else { throw LoginError.wrongPassword(attemptsLeft: 2) }
    return "token-123"
}

do {
    let token = try login(user: "ada", password: "nope")
    print(token)
} catch LoginError.wrongPassword(let left) {
    print("Try again, \(left) attempts left")
} catch {
    print("Something else went wrong: \(error)")   // `error` is implicit
}

// Typed throws (Swift 6): the error type is part of the signature
func parse(_ text: String) throws(LoginError) -> Int {
    guard let n = Int(text) else { throw .emptyUsername }
    return n
}

// Result: success or failure as a value (handy for storing or passing around)
func fetch() -> Result<[String], LoginError> { .success(["a"]) }
switch fetch() {
case .success(let items): print(items)
case .failure(let error): print(error)
}
let items = try? fetch().get()          // [String]?

// defer: always runs when the scope exits (success or throw)
func readFile() throws {
    print("open")
    defer { print("close") }            // guaranteed cleanup
    throw LoginError.emptyUsername
}

// rethrows: throws only if the closure you pass throws
func twice(_ work: () throws -> Void) rethrows { try work(); try work() }
```

## Predict
In `readFile()` above, what gets printed, and in which order?

## Common mistakes
- `try!` in app code. It crashes on real-world input. Reserve it for things
  bundled with the app that cannot fail.
- `try?` everywhere. It silently swallows the reason; log or show the error when it matters.
- Catch-all `catch {}` with an empty body. At least log it.

## Exercises
Typed-throws validation, a throwing vending machine, `Result` parsing, `try?`,
and `defer` cleanup on both paths. ★ 1, 4 · ★★ 2–3 · ★★★ 5

## Check yourself
1. What's the difference between `try?` and `try!`?
2. When is `Result` more useful than `throws`?
3. When does a `defer` block run?

<details><summary>Answers</summary>

1. `try?` gives `nil` on failure; `try!` crashes.
2. When you need to store an outcome or pass it around (for example in a
   completion handler, or a `LoadState`).
3. When the enclosing scope exits, however it exits: normally, through
   `return`, or because an error was thrown.
4. (Predict) "open", then "close" (and then the error propagates).
</details>

**Read more:** The Swift Programming Language: "Error Handling".
