import Testing
@testable import Exercises

@Suite("Chapter 04 — Collections")
struct Chapter04Tests {
    @Test func filterMapReduce() {
        #expect(evens(in: [1, 2, 3, 4, 6]) == [2, 4, 6])
        #expect(squares(of: [1, 2, 3]) == [1, 4, 9])
        #expect(total(of: [1, 2, 3, 4]) == 10)
        #expect(total(of: []) == 0)
    }

    @Test func uniqueAndSorted() {
        #expect(uniqueSorted([3, 1, 3, 2]) == [1, 2, 3])
    }

    @Test func countsWords() {
        #expect(wordCounts(in: "the cat The") == ["the": 2, "cat": 1])
    }

    @Test func groupsByFirstLetter() {
        let groups = groupByFirstLetter(["apple", "avocado", "banana", ""])
        #expect(groups == ["a": ["apple", "avocado"], "b": ["banana"]])
    }

    @Test func intersectsSets() {
        #expect(commonElements([1, 2, 3, 4], [3, 4, 5]) == [3, 4])
    }

    @Test func findsTopScorerWithTieBreak() {
        #expect(topScorer(["ann": 3, "bob": 9, "cy": 5]) == "bob")
        #expect(topScorer(["zoe": 7, "amy": 7]) == "amy")
        #expect(topScorer([:]) == nil)
    }

    @Test func chunks() {
        #expect(chunked([1, 2, 3, 4, 5], size: 2) == [[1, 2], [3, 4], [5]])
        #expect(chunked([], size: 3) == [])
    }

    @Test func rotates() {
        #expect(rotate([1, 2, 3, 4, 5], by: 2) == [4, 5, 1, 2, 3])
        #expect(rotate([1, 2, 3], by: 4) == [3, 1, 2])
        #expect(rotate([1, 2, 3], by: 0) == [1, 2, 3])
        #expect(rotate([], by: 3) == [])
    }
}
