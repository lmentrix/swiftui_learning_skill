# 04 · Collections: Array, Dictionary, Set

**Exercises:** `Sources/Exercises/Chapter04_Collections.swift` · **Check:** `swift test --filter Chapter04`

## Why
Lists of messages, settings keyed by name, tags without duplicates: apps are
full of groups of values. Swift gives you three core collections and a toolkit
of transformations that replace most hand-written loops.

## Mental model
| Type | Ordered? | Duplicates? | Look up by | Use for |
|---|---|---|---|---|
| `Array<T>` / `[T]` | yes | yes | position | lists, feeds, rows |
| `Dictionary<K, V>` / `[K: V]` | no | unique keys | key | lookup tables, counts |
| `Set<T>` | no | no | membership | tags, "seen" tracking |

All three are **value types**: assigning one copies it (cheaply, via
copy-on-write), so changing a copy never changes the original.

## The essentials

```swift
var scores = [72, 95, 88]
scores.append(61)
scores += [70]
scores[0]                         // 72 (crashes if out of range)
scores.first; scores.last         // optionals
scores.contains(95)
scores.firstIndex(of: 88)         // Optional(2)
scores.remove(at: 0)
scores.sort()                     // in place;  sorted() returns a copy

var ages = ["Ada": 36, "Alan": 41]
ages["Grace"] = 85                // insert/update
ages["Ada"]                       // Optional(36): the key might not exist
ages["Zed", default: 0] += 1      // counting pattern
for (name, age) in ages { print(name, age) }   // order not guaranteed
ages.keys.sorted()

let tags: Set = ["swift", "ios", "swift"]      // 2 elements
tags.contains("ios")
tags.union(["ui"]); tags.intersection(["ios", "mac"])

// The transformation toolkit
let numbers = [1, 2, 3, 4, 5, 6]
numbers.filter { $0.isMultiple(of: 2) }     // [2, 4, 6]
numbers.map { $0 * 10 }                     // [10, 20, ...]
numbers.reduce(0, +)                        // 21
numbers.allSatisfy { $0 > 0 }               // true
numbers.max(by: <)                          // Optional(6)
numbers.prefix(2); numbers.dropFirst(2)
Dictionary(grouping: ["apple", "avocado", "kiwi"], by: { $0.first! })
zip(["a", "b"], [1, 2])                     // ("a",1), ("b",2)
for (index, value) in numbers.enumerated() { _ = (index, value) }
stride(from: 0, to: 10, by: 3)              // 0, 3, 6, 9
```

## Predict
```swift
var a = [1, 2, 3]
var b = a
b.append(4)
print(a.count)
```

## Common mistakes
- Reading `array[i]` without checking bounds. Prefer `first`, `last`, or check `indices.contains(i)`.
- Relying on dictionary or set order. Sort when order matters (for example in a UI list).
- Writing `for` loops that build arrays by hand when `map`/`filter` say it in one line.

## Exercises
filter/map/reduce, uniqueness, word counts, grouping, set intersection, the top
scorer with a tie-break, chunking, rotation. ★ 1–4 · ★★ 5–8 · ★★★ 9–10

## Check yourself
1. Which collection would you use to remember which items a user has already seen?
2. Why does `dict[key]` return an optional?
3. What does copy-on-write mean for performance?

<details><summary>Answers</summary>

1. A `Set`, which gives fast membership checks and no duplicates.
2. The key might not be present.
3. Copies share storage until one of them is modified, so passing collections
   around is cheap.
4. (Predict) `3`. `b` is a separate copy.
</details>

**Read more:** The Swift Programming Language: "Collection Types".
