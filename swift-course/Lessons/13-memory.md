# 13 · Memory management: ARC, weak, unowned

**Exercises:** `Sources/Exercises/Chapter13_Memory.swift` · **Check:** `swift test --filter Chapter13`

## Why
Swift frees class instances automatically, but only when nothing refers to them
any more. Two objects that hold each other strongly are never freed: a **retain
cycle**, which is a memory leak. Knowing when to write `weak` is a core
interview topic and a real source of bugs in apps.

## Mental model
**ARC** (Automatic Reference Counting) keeps a count of *strong* references to
each class instance. When the count reaches 0, the object is freed and its
`deinit` runs. Structs and enums are values, so ARC doesn't apply to them in
the same way.

```
tenant ──strong──▶ apartment          tenant ──strong──▶ apartment
   ▲                    │                ▲                    │
   └──────strong────────┘                └ ─ ─ weak ─ ─ ─ ─ ─ ┘
  cycle: never freed ❌                 freed when owners let go ✅
```

## The essentials

```swift
final class Person {
    let name: String
    var apartment: Apartment?
    init(name: String) { self.name = name }
    deinit { print("\(name) freed") }
}

final class Apartment {
    weak var tenant: Person?          // weak: doesn't keep the person alive,
    deinit { print("apartment freed") } // becomes nil when the person goes away
}

do {
    let ada = Person(name: "Ada")
    let flat = Apartment()
    ada.apartment = flat
    flat.tenant = ada
}   // prints "Ada freed" and "apartment freed" thanks to `weak`

// unowned: like weak but non-optional. Only use it when the other object
// is guaranteed to outlive this one (accessing a freed unowned ref crashes).
final class Customer { var card: Card?; deinit { print("customer freed") } }
final class Card {
    unowned let owner: Customer
    init(owner: Customer) { self.owner = owner }
}

// Closures capture strongly too; a capture list breaks the cycle
final class Timer {
    var tick: (() -> Void)?
    var count = 0
    func start() {
        tick = { [weak self] in
            guard let self else { return }
            self.count += 1
        }
    }
}
```

**Rules of thumb**
- Parent → child: strong. Child → parent (delegates, back-references): `weak`.
- A closure *stored on* an object that uses `self`: `[weak self]`.
- Closures that run immediately (`map`, `filter`) or SwiftUI view structs: no
  cycle, no `weak` needed.
- `deinit` printing is the simplest leak detector; Xcode's Memory Graph
  Debugger is the professional one.

## Predict
In the `Person`/`Apartment` example, what is printed if `tenant` is strong instead of `weak`?

## Common mistakes
- `[weak self]` in *every* closure out of fear. It's only needed when the closure is stored by something `self` owns.
- `unowned` where the lifetime isn't guaranteed, which crashes.
- Thinking structs leak. A struct can hold class references, but it can't be part of a cycle by itself.

## Exercises
Fix a tenant/apartment cycle with `weak`, fix a stored-closure cycle with a
capture list, use `unowned` for a credit card, and predict value-vs-reference
behaviour. ★ 4 · ★★ 1, 2 · ★★★ 3

## Check yourself
1. What does ARC count?
2. What's the difference between `weak` and `unowned`?
3. Why don't SwiftUI views need `[weak self]`?

<details><summary>Answers</summary>

1. Strong references to each class instance.
2. `weak` is optional and becomes nil when the object is freed; `unowned` is
   non-optional and assumes the object is still alive.
3. Views are structs (values), so there's no reference cycle to create.
4. (Predict) Nothing. Neither object is ever freed.
</details>

**Read more:** The Swift Programming Language: "Automatic Reference Counting".
