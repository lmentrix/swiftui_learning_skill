import Testing
@testable import Exercises

@Suite("Chapter 11 — Generics")
struct Chapter11Tests {
    @Test func stackIsLastInFirstOut() {
        var stack = Stack<String>()
        #expect(stack.isEmpty)
        stack.push("a")
        stack.push("b")
        #expect(stack.count == 2)
        #expect(stack.peek == "b")
        #expect(stack.pop() == "b")
        #expect(stack.pop() == "a")
        #expect(stack.pop() == nil)
        #expect(stack.isEmpty)
    }

    @Test func largestWorksForAnyComparable() {
        #expect(largest([3, 9, 2]) == 9)
        #expect(largest(["pear", "apple", "zucchini"]) == "zucchini")
        #expect(largest([Double]()) == nil)
    }

    @Test func countsOccurrences() {
        #expect(countOccurrences(of: "a", in: ["a", "b", "a"]) == 2)
        #expect(countOccurrences(of: 7, in: [1, 2]) == 0)
    }

    @Test func findsFirstDuplicate() {
        #expect(firstDuplicate([3, 1, 4, 1, 5, 3]) == 1)
        #expect(firstDuplicate(["x", "y"]) == nil)
    }

    @Test func makesPairs() {
        let pairs = makePairs([1, 2, 3], ["a", "b"])
        #expect(pairs.count == 2)
        #expect(pairs.map(\.first) == [1, 2])
        #expect(pairs.map(\.second) == ["a", "b"])
    }

    @Test func associatedTypes() {
        #expect(haveSameItems(Shelf(items: ["a", "b"]), Shelf(items: ["a", "b"])))
        #expect(!haveSameItems(Shelf(items: ["a"]), Shelf(items: ["b"])))
    }

    @Test func existentials() {
        let shapes: [any HasArea] = [Tile(side: 2), Tile(side: 1), Disk(radius: 0)]
        #expect(totalArea(shapes) == 5)
    }

    @Test func opaqueReturnType() {
        #expect(makeTile(withArea: 9).area == 9)
    }
}
