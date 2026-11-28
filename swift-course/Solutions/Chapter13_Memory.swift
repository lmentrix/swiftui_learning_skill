// Chapter 13 — Memory management: ARC, strong/weak/unowned, retain cycles
// Lesson: Lessons/13-memory.md      Tests: swift test --filter Chapter13

/// Records which objects have been deallocated, so tests can check for leaks.
final class DeinitTracker {
    private(set) var events: [String] = []
    func record(_ event: String) { events.append(event) }
}

/// 1. A tenant and an apartment refer to each other. If both references are
/// strong, neither is ever freed (a retain cycle). Fix `Apartment.tenant`.
final class Tenant {
    let name: String
    var apartment: Apartment?
    private let tracker: DeinitTracker

    init(name: String, tracker: DeinitTracker) {
        self.name = name
        self.tracker = tracker
    }
    deinit { tracker.record("Tenant \(name)") }
}

final class Apartment {
    let unit: String
    // SOLUTION-BEGIN
    weak var tenant: Tenant?
    // SOLUTION-END: var tenant: Tenant?   // TODO: this strong reference creates a cycle
    private let tracker: DeinitTracker

    init(unit: String, tracker: DeinitTracker) {
        self.unit = unit
        self.tracker = tracker
    }
    deinit { tracker.record("Apartment \(unit)") }
}

/// 2. A closure stored on an object that captures `self` strongly is another
/// cycle. Make `configure()` capture `self` weakly.
final class Downloader {
    var onComplete: (() -> Void)?
    private(set) var finished = false
    private let tracker: DeinitTracker

    init(tracker: DeinitTracker) { self.tracker = tracker }

    func configure() {
        // SOLUTION-BEGIN
        onComplete = { [weak self] in
            self?.finished = true
        }
        // SOLUTION-END: onComplete = { self.finished = true }   // TODO: this captures self strongly
    }

    deinit { tracker.record("Downloader") }
}

/// 3. `unowned`: a card can't exist without its customer, and the customer
/// always outlives it, so the card's reference can be unowned (non-optional).
final class Customer {
    let name: String
    var card: CreditCard?
    private let tracker: DeinitTracker

    init(name: String, tracker: DeinitTracker) {
        self.name = name
        self.tracker = tracker
    }
    deinit { tracker.record("Customer \(name)") }
}

final class CreditCard {
    let number: Int
    // SOLUTION-BEGIN
    unowned let customer: Customer
    // SOLUTION-END: let customer: Customer   // TODO: a strong back-reference leaks both objects
    private let tracker: DeinitTracker

    init(number: Int, customer: Customer, tracker: DeinitTracker) {
        self.number = number
        self.customer = customer
        self.tracker = tracker
    }
    deinit { tracker.record("Card \(number)") }
}

/// 4. Value types are copied, reference types are shared. Return the two
/// numbers this code produces — then run it in your head before checking.
///
///     let a = [1, 2, 3]; var b = a; b.append(4)          → a.count
///     let x = BoxedInt(1); let y = x; y.value = 99      → x.value
final class BoxedInt {
    var value: Int
    init(_ value: Int) { self.value = value }
}

func copySemanticsQuiz() -> (arrayCount: Int, boxedValue: Int) {
    // SOLUTION-BEGIN
    let a = [1, 2, 3]
    var b = a
    b.append(4)
    let x = BoxedInt(1)
    let y = x
    y.value = 99
    _ = b
    return (a.count, x.value)
    // SOLUTION-END: return (0, 0)   // TODO: replace with your predictions (or the code)
}
