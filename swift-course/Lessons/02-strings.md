# 02 · Strings and characters

**Exercises:** `Sources/Exercises/Chapter02_Strings.swift` · **Check:** `swift test --filter Chapter02`

## Why
Almost every app shows, searches or parses text. Swift strings are fully
Unicode-correct: "é", "👍🏽" and "🇯🇵" each count as one character, as a human
reader expects.

## Mental model
A `String` is a collection of `Character`s, and a `Character` is what a person
sees as one symbol, even if it's made of several Unicode scalars or bytes. That
is why you can't write `text[3]`: finding the 4th character means walking the
string, so Swift makes you use indices on purpose.

```
"café"   → Characters: c a f é          count = 4
          → UTF-8 bytes: 63 61 66 C3 A9  utf8.count = 5
```

## The essentials

```swift
let name = "Ada"
let intro = "Hi \(name), you are \(30 + 6)."   // interpolation runs any expression
let poem = """
    Multi-line strings
    keep their line breaks.
    """

name.count                 // 3
name.isEmpty               // false
name.uppercased()          // "ADA"
name.hasPrefix("A")        // true
name.contains("d")         // true

for character in name { print(character) }   // A, d, a

// Strings are collections, so collection tools work:
"hello".filter { $0 != "l" }            // "heo"
String("hello".reversed())              // "olleh"
"a,b,c".split(separator: ",")           // ["a", "b", "c"] (Substrings)
["a", "b"].joined(separator: "-")       // "a-b"

// Indices instead of integers
let word = "Swift"
let second = word[word.index(after: word.startIndex)]   // "w"
word.first                                              // Optional("S")
word.prefix(3)                                          // "Swi"

// Character properties
("7" as Character).isNumber                             // true
("é" as Character).isLetter                             // true

// Lower level views when you need them
word.utf8.count
word.unicodeScalars.first?.value                        // 83
```

`split` returns `Substring`s that share memory with the original string. Wrap
them in `String(...)` before you store them long-term.

## Predict
What does `"👨‍👩‍👧".count` print? (It's one family emoji made of several people.)

## Common mistakes
- `text[0]` doesn't compile. Use `text.first`, `prefix`, or an index.
- Comparing `count` to a byte length from a server. Characters aren't bytes.
- Forgetting case: compare `a.lowercased() == b.lowercased()`, or for user-facing
  search use `localizedStandardContains`.

## Exercises
Greeting, palindrome, vowels, initials, reversing words, character frequency, a
Caesar cipher, and characters vs. bytes. ★ 1–3 · ★★ 4–6 · ★★★ 7–8

## Check yourself
1. Why doesn't Swift allow `string[5]`?
2. What's the difference between `String` and `Substring`?
3. How do you count how many times each character appears in one pass?

<details><summary>Answers</summary>

1. Characters have different byte sizes, so integer indexing would hide an O(n)
   walk. Swift makes the cost visible with `String.Index`.
2. A `Substring` is a view into another string's storage; convert it with
   `String(sub)` to store it independently.
3. A `[Character: Int]` dictionary with `counts[c, default: 0] += 1`.
4. (Predict) `1`.
</details>

**Read more:** The Swift Programming Language: "Strings and Characters".
