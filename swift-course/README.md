# Swift Course: learn the whole Swift language by doing

A hands-on course in 17 chapters, from `let` and `var` to actors, result
builders and a full game model. Each chapter has:

- a **lesson** (`Lessons/NN-*.md`): why the feature exists, a mental model,
  examples that compile, a "predict" question, common mistakes and self-check
  questions;
- **exercises** (`Sources/Exercises/ChapterNN_*.swift`): functions and types
  with `// TODO` bodies for you to fill in;
- **tests** (`Tests/ExercisesTests/`) that turn green when your code is right.

It's the Level 1 project of the
[swiftui-tutor](https://github.com/lmentrix/swiftui_learning_skill) course, and
it ends with the model of the game you'll build a SwiftUI interface for next.

## Setup

You need Swift 6 or later.

- **Mac:** install Xcode 16 or later from the App Store. Open `Package.swift`
  in Xcode; it opens as a project. Press **⌘U** to run the tests, and use the
  diamond next to any test to run just that one.
- **Terminal (Mac, Linux, Windows):** install Swift from
  [swift.org/install](https://www.swift.org/install), then run commands in this folder.
- **VS Code:** install the official Swift extension. Tests appear in the Testing panel.

```bash
swift test --filter Chapter01
```

Every test fails at first. That's expected: they're your to-do list.

## How to study one chapter

1. **Read** `Lessons/NN-*.md`. Answer the *Predict* question before you read on.
2. **Experiment** in `Sources/Playground/main.swift`, then `swift run Playground`.
3. **Solve** the exercises in `Sources/Exercises/ChapterNN_*.swift`. Replace
   each `// TODO` and its placeholder line with your code.
4. **Check** with `swift test --filter ChapterNN` until every test passes.
5. **Answer** the *Check yourself* questions at the end of the lesson without peeking.
6. **Tick** the chapter in [PROGRESS.md](PROGRESS.md).

Stuck? Ask Claude with the swiftui-tutor skill installed, for example
*"I'm on Chapter 07 exercise 6 (memoize), give me a hint, not the answer"* or
*"review my Chapter 09 solutions"*. The `Solutions/` folder has the answer key.
Use it to compare **after** your tests pass, not before.

## Chapters

| # | Chapter | You'll learn | Weeks* |
|---|---|---|---|
| 01 | Basics | constants, types, conversions, operators, tuples, overflow | 1 |
| 02 | Strings | interpolation, Unicode, characters vs. bytes, string algorithms | 1 |
| 03 | Optionals | `if let`, `guard let`, `??`, optional chaining, `compactMap` | 1 |
| 04 | Collections | Array, Dictionary, Set, map/filter/reduce, grouping | 1–2 |
| 05 | Control flow | `switch` with ranges, tuples and types, loops, labels, `guard` | 2 |
| 06 | Functions | labels, defaults, variadics, `inout`, functions as values, recursion | 2 |
| 07 | Closures | trailing closures, capturing, `@escaping`, `@autoclosure`, memoization | 2–3 |
| 08 | Structs & classes | value vs. reference, computed properties, `mutating`, `private(set)`, inheritance, failable init | 3 |
| 09 | Enums | raw and associated values, `CaseIterable`, `indirect`, state modelling | 3 |
| 10 | Protocols & extensions | default implementations, `Comparable`, constrained extensions, composition | 4 |
| 11 | Generics | generic types and functions, constraints, associated types, `some` vs. `any` | 4 |
| 12 | Errors | `throws`, typed throws, `Result`, `try?`, `defer` | 5 |
| 13 | Memory | ARC, retain cycles, `weak`, `unowned`, capture lists | 5 |
| 14 | Concurrency | `async`/`await`, `async let`, task groups, actors, cancellation, `@MainActor`, `Sendable` | 6 |
| 15 | Advanced features | property wrappers, result builders, key paths, subscripts, operators, macros | 6–7 |
| 16 | Codable & Foundation | JSON encoding and decoding, `CodingKeys`, dates, custom decoding | 7 |
| 17 | Capstone | a generic memory-game model, ready for a SwiftUI UI | 8 |

\*At about 5 hours a week. Go faster or slower; the tests don't care.

124 tests in total. Exercises are marked ★ (warm-up), ★★ (apply) and ★★★ (stretch) in each lesson.

## Project layout

```
swift-course/
├── Package.swift
├── Lessons/                 read these
├── Sources/Exercises/       write your code here
├── Sources/Playground/      free experiments: swift run Playground
├── Tests/ExercisesTests/    don't edit; they check your work
├── Solutions/               answer key (with SOLUTION markers)
├── PROGRESS.md              your checklist
└── scripts/                 maintainer tools (see below)
```

## For maintainers

`Solutions/` is the single source of truth. Each answer sits between
`// SOLUTION-BEGIN` and `// SOLUTION-END: <placeholder>` markers.

```bash
python3 scripts/make_exercises.py      # regenerate Sources/Exercises from Solutions
scripts/check_solutions.sh             # run all tests against the solutions (must be 124/124)
```

Placeholders must compile and must never crash, so a student's test run always
finishes and shows which exercises remain.

## License

MIT
