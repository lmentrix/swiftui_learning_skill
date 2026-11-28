import Testing
@testable import Exercises

@Suite("Chapter 17 — Capstone: memory game")
struct Chapter17Tests {
    /// Pairs: 0 & 1 are "A", 2 & 3 are "B", 4 & 5 are "C".
    func newGame() -> MemoryGame<String> {
        MemoryGame(numberOfPairs: 3) { ["A", "B", "C"][$0] }
    }

    func card(_ id: Int, in game: MemoryGame<String>) -> MemoryGame<String>.Card? {
        game.cards.first { $0.id == id }
    }

    @Test func startsWithPairsFaceDown() {
        let game = newGame()
        #expect(game.cards.map(\.id) == [0, 1, 2, 3, 4, 5])
        #expect(game.cards.map(\.content) == ["A", "A", "B", "B", "C", "C"])
        #expect(game.cards.allSatisfy { !$0.isFaceUp && !$0.isMatched })
        #expect(game.score == 0)
        #expect(game.indexOfOnlyFaceUpCard == nil)
    }

    @Test func choosingFlipsACard() throws {
        var game = newGame()
        game.choose(try #require(card(0, in: game)))
        #expect(card(0, in: game)?.isFaceUp == true)
        #expect(game.indexOfOnlyFaceUpCard == 0)
    }

    @Test func matchingPairScores() throws {
        var game = newGame()
        game.choose(try #require(card(0, in: game)))
        game.choose(try #require(card(1, in: game)))
        #expect(card(0, in: game)?.isMatched == true)
        #expect(card(1, in: game)?.isMatched == true)
        #expect(game.score == 2)
    }

    @Test func mismatchCostsAPointThenFlipsBack() throws {
        var game = newGame()
        game.choose(try #require(card(0, in: game)))
        game.choose(try #require(card(2, in: game)))
        #expect(game.score == -1)
        #expect(card(0, in: game)?.isFaceUp == true && card(2, in: game)?.isFaceUp == true)
        game.choose(try #require(card(4, in: game)))
        #expect(card(0, in: game)?.isFaceUp == false)
        #expect(card(2, in: game)?.isFaceUp == false)
        #expect(card(4, in: game)?.isFaceUp == true)
    }

    @Test func choosingAFaceUpOrMatchedCardDoesNothing() throws {
        var game = newGame()
        game.choose(try #require(card(0, in: game)))
        game.choose(try #require(card(0, in: game)))
        #expect(game.score == 0)
        game.choose(try #require(card(1, in: game)))
        let before = game.cards
        game.choose(try #require(card(1, in: game)))
        #expect(game.cards == before)
        #expect(game.score == 2)
    }

    @Test func completesWhenAllMatched() throws {
        var game = newGame()
        for id in 0..<6 {
            game.choose(try #require(card(id, in: game)))
        }
        #expect(game.isComplete)
        #expect(game.score == 6)
    }

    @Test func shuffleKeepsTheSameCards() {
        var game = newGame()
        game.shuffle()
        #expect(game.cards.map(\.id).sorted() == [0, 1, 2, 3, 4, 5])
    }
}
