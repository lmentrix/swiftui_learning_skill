// Chapter 17 — Capstone: the model of a memory (matching) card game
// Lesson: Lessons/17-capstone.md      Tests: swift test --filter Chapter17
//
// This is pure Swift with no UI. In the SwiftUI course you will put a
// grid of cards on screen that calls `choose(_:)` when tapped.

/// The rules:
/// - The game starts with every card face down. Card ids are 0..<(2 × pairs);
///   cards 2i and 2i + 1 share content(i). `shuffle()` reorders them.
/// - Choosing a matched card, or a card that is already face up, does nothing.
/// - If exactly one other unmatched card is face up, the chosen card turns face
///   up too. If their contents are equal, both become matched and the score
///   goes up by 2. If not, the score goes down by 1 and both stay face up.
/// - Otherwise (no face-up card, or two unmatched face-up cards), every
///   unmatched card turns face down and the chosen card turns face up.
struct MemoryGame<CardContent: Equatable> {
    struct Card: Identifiable, Equatable {
        let id: Int
        let content: CardContent
        var isFaceUp = false
        var isMatched = false
    }

    private(set) var cards: [Card]
    private(set) var score = 0

    init(numberOfPairs: Int, content: (Int) -> CardContent) {
        // TODO: write your code here
        self.cards = []
    }

    /// The index of the only face-up, unmatched card — or nil if there are
    /// none or more than one.
    var indexOfOnlyFaceUpCard: Int? {
        // TODO: write your code here
        return nil
    }

    /// True once every card is matched.
    var isComplete: Bool {
        // TODO: write your code here
        return false
    }

    mutating func choose(_ card: Card) {
        // TODO: write your code here
    }

    mutating func shuffle() {
        // TODO: write your code here
    }
}
