# 17 · Capstone: a memory game model

**Exercises:** `Sources/Exercises/Chapter17_Capstone.swift` · **Check:** `swift test --filter Chapter17`

## Why
This brings the course together: a generic struct, a nested `Identifiable`
type, `private(set)`, computed properties, `mutating` methods, closures,
optionals and collection algorithms, all in one model. It is also the exact
model you'll put a SwiftUI interface on in the next course, so you'll start
SwiftUI already owning the logic.

## The design (read before coding)

```
MemoryGame<CardContent: Equatable>       ← generic: emoji, images, numbers…
├── Card: Identifiable, Equatable
│   ├── id: Int            (stable identity, needed later by SwiftUI's ForEach)
│   ├── content: CardContent
│   ├── isFaceUp: Bool
│   └── isMatched: Bool
├── private(set) var cards: [Card]       ← views can read, only the game changes it
├── private(set) var score: Int
├── var indexOfOnlyFaceUpCard: Int?      ← computed, never stored, so it can't go stale
├── var isComplete: Bool
├── mutating func choose(_ card: Card)   ← the only way the game changes
└── mutating func shuffle()
```

The rules are in the doc comment at the top of the exercise file. Read them
twice. Keeping "which card is face up" as a **computed** property instead of a
stored one means there's a single source of truth. That's the habit SwiftUI
rewards most.

## Suggested order (vertical slices)
1. `init`: build the pairs. Run the tests; `startsWithPairsFaceDown` should pass.
2. `indexOfOnlyFaceUpCard` and the "no face-up card" branch of `choose`.
3. The match branch, then the mismatch branch.
4. The "ignore face-up or matched cards" guard.
5. `isComplete` and `shuffle`.

Run `swift test --filter Chapter17` after each step.

## Hints (open one at a time)

<details><summary>Hint 1: finding the chosen card</summary>

The `card` passed in is a *copy*. Find its index in `cards` by id:
`cards.firstIndex(where: { $0.id == card.id })`.
</details>

<details><summary>Hint 2: indexOfOnlyFaceUpCard</summary>

Filter `cards.indices` to the face-up, unmatched ones; return the first only if
there is exactly one.
</details>

<details><summary>Hint 3: the shape of choose</summary>

`guard` the index, not-face-up and not-matched. Then
`if let other = indexOfOnlyFaceUpCard { … compare contents … } else { … turn all unmatched face down, flip chosen … }`.
</details>

## Stretch goals ★★★
- Add a `seenCards` set and only penalize mismatches on cards that were seen before.
- Add `static func emojiGame(theme: [String], pairs: Int) -> MemoryGame<String>`.
- Write two more tests of your own with Swift Testing: one for a full winning
  game and one for an invalid `numberOfPairs`.

## Rubric (if you want a grade)
| | Points |
|---|---|
| All Chapter 17 tests pass | 50 |
| `choose` is readable: guard first, two clear branches, no duplicated logic | 20 |
| No force unwraps; good names; comments explain *why* | 15 |
| At least one stretch goal with your own tests | 15 |

Ask Claude (with the swiftui-tutor skill) to "review my Chapter 17 capstone"
for honest feedback against this rubric.

## Next
You've covered the Swift language. Continue with **Level 2: SwiftUI foundations**
in the swiftui-tutor curriculum, and your first project is putting this game on screen.
