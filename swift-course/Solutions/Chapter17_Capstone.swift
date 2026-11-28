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
        // SOLUTION-BEGIN
        var cards: [Card] = []
        for pairIndex in 0..<max(numberOfPairs, 0) {
            let value = content(pairIndex)
            cards.append(Card(id: pairIndex * 2, content: value))
            cards.append(Card(id: pairIndex * 2 + 1, content: value))
        }
        self.cards = cards
        // SOLUTION-END: self.cards = []
    }

    /// The index of the only face-up, unmatched card — or nil if there are
    /// none or more than one.
    var indexOfOnlyFaceUpCard: Int? {
        // SOLUTION-BEGIN
        let faceUp = cards.indices.filter { cards[$0].isFaceUp && !cards[$0].isMatched }
        return faceUp.count == 1 ? faceUp.first : nil
        // SOLUTION-END: return nil
    }

    /// True once every card is matched.
    var isComplete: Bool {
        // SOLUTION-BEGIN
        return !cards.isEmpty && cards.allSatisfy(\.isMatched)
        // SOLUTION-END: return false
    }

    mutating func choose(_ card: Card) {
        // SOLUTION-BEGIN
        guard let chosenIndex = cards.firstIndex(where: { $0.id == card.id }),
              !cards[chosenIndex].isFaceUp,
              !cards[chosenIndex].isMatched
        else { return }

        if let otherIndex = indexOfOnlyFaceUpCard {
            cards[chosenIndex].isFaceUp = true
            if cards[chosenIndex].content == cards[otherIndex].content {
                cards[chosenIndex].isMatched = true
                cards[otherIndex].isMatched = true
                score += 2
            } else {
                score -= 1
            }
        } else {
            for index in cards.indices where !cards[index].isMatched {
                cards[index].isFaceUp = false
            }
            cards[chosenIndex].isFaceUp = true
        }
        // SOLUTION-END:
    }

    mutating func shuffle() {
        // SOLUTION-BEGIN
        cards.shuffle()
        // SOLUTION-END:
    }
}
