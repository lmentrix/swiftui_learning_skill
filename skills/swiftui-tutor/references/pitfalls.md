# Common Pitfalls (cause → fix)

Use when debugging or reviewing student code. Each entry: symptom, cause, fix.

## State and data flow

1. **"My @State resets when the parent changes."**
   Cause: the view's identity changes (it sits in an `if` branch, has `.id(...)` that
   changes, or a `ForEach` id that isn't stable). Fix: stabilise identity; move state up.

2. **"The child's value doesn't update when the parent's does."**
   Cause: `@State var value: Int` initialised from the parent — `@State` copies once.
   Fix: `let value` (read-only) or `@Binding var value` (read-write).

3. **"Changes in my model don't show on screen."**
   Causes: model is a `struct` held in a class without observation; class missing
   `@Observable`; mixing `ObservableObject` with `@State`/`@Environment(Type.self)`;
   mutating a copy (`var m = store.item; m.x = 1`). Fix: `@Observable final class`,
   mutate the stored property itself.

4. **"Cannot find '$model' in scope" with @Environment.**
   Cause: `@Environment` has no projected value. Fix: `@Bindable var model = model` in
   `body`.

5. **"My view model is recreated / network call fires repeatedly."**
   Cause: `let model = Model()` or `@Bindable var model = Model()` as a stored property
   in a child view — recreated on each parent update; or work in `init`. Fix: own it
   with `@State` high enough in the tree; start work in `.task`.

6. **"Modifying state during view update" warning.**
   Cause: setting state inside `body` or in a computed property that `body` reads.
   Fix: change state in actions, `.task`, `.onChange`, or `.onAppear`.

7. **`ForEach(items, id: \.self)` glitches, wrong row edited, duplicate-id warnings.**
   Fix: make the type `Identifiable` with a stored stable `id`.

8. **`var id: UUID { UUID() }`** — new id every read; rows rebuild constantly.
   Fix: `let id = UUID()` stored.

9. **Naming a model `Task`**, then `Task { }` fails to compile.
   Fix: rename (`TodoItem`) or write `_Concurrency.Task`.

## Layout

10. **Background colours only the text, not the row.** Modifier order or missing
    `.frame(maxWidth: .infinity)` before `.background`.

11. **Image overflows the screen.** `Image` uses its pixel size; add `.resizable()`
    then `.scaledToFit()`/`.scaledToFill()` + `.clipped()`.

12. **`GeometryReader` breaks the layout** (content jumps to top-leading, takes all
    space). Use `onGeometryChange`, `containerRelativeFrame`, or put the reader in a
    `.background`.

13. **Tap only works on the text, not the whole row.** Add
    `.contentShape(.rect)` before `.onTapGesture`, or use a `Button`.

14. **Text truncated at large Dynamic Type.** Fixed frames/heights. Remove fixed
    heights, allow wrapping, switch to vertical layout at accessibility sizes.

## Navigation and presentation

15. **`navigationDestination` inside `List` rows / lazy containers** — warnings,
    unreliable pushes. Attach it to the `List` or a view directly inside the stack.

16. **Nested `NavigationStack`s** (stack inside a pushed view) — double bars, broken
    back. One stack per column/tab, at the root.

17. **Sheet shows stale data** with `isPresented` + separate `selected` optional.
    Use `.sheet(item: $selected)`.

18. **`dismiss()` does nothing.** Called from the presenting view's environment
    instead of inside the presented view. Read `@Environment(\.dismiss)` in the sheet.

## Concurrency

19. **"Main actor-isolated property can not be referenced from a nonisolated context."**
    Model used from a background context. Mark the model `@MainActor` (or rely on the
    target's MainActor default isolation in Xcode 26+), and do background work in an
    actor or `@concurrent` function, returning `Sendable` values.

20. **Work continues after leaving the screen.** Using `onAppear { Task { } }`.
    Use `.task` (auto-cancelled) and check `Task.isCancelled` in long loops.

21. **UI freezes.** Heavy synchronous work (JSON of megabytes, image processing,
    sorting huge arrays) on the main actor. Move it off with `@concurrent`/an actor.

22. **`Task.sleep(nanoseconds:)` confusion.** Prefer `Task.sleep(for: .seconds(1))`.

## SwiftData

23. **"Failed to find any currently loaded container for Book."** Missing
    `.modelContainer(for:)` on the scene or in the preview.

24. **Preview crashes with @Query.** Add `.modelContainer(for: Book.self, inMemory: true)`.

25. **Passing models between actors** — crash or data race. Pass
    `persistentModelID` and refetch in the other context.

26. **CloudKit sync silently not working.** Non-optional properties without defaults,
    `@Attribute(.unique)`, or non-optional relationships.

## Swift language

27. **Force unwrap crashes** (`!`). Use `if let`/`guard let`/`??`.

28. **Value-type surprise**: editing a copy of a struct from an array
    (`var item = items[0]; item.done = true` doesn't change the array).
    Mutate `items[0].done` or use bindings `ForEach($items) { $item in }`.

29. **Retain cycles** in class closures (timers, Combine sinks, notification
    observers): use `[weak self]`. Not needed in SwiftUI view structs.

## Tooling

30. **"The compiler is unable to type-check this expression in reasonable time."**
    A huge `body` or a long arithmetic expression mixing literal types. Split into
    subviews / computed properties; annotate types. (ContentBuilder in Xcode 27
    improves this but splitting is still good design.)

31. **Preview won't load.** Read the diagnostics button; common causes: a crash in
    `init`, missing environment object/container, a dependency on real network data.
    Give previews fakes and in-memory stores.
