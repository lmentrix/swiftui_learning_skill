import Foundation
import Testing
@testable import Exercises

@Suite("Chapter 16 — Codable and Foundation")
struct Chapter16Tests {
    @Test func decodesRecipes() throws {
        let json = #"[{"name": "Omelette", "minutes": 5, "ingredients": ["egg", "butter"]}]"#
        #expect(try decodeRecipes(from: json) == [Recipe(name: "Omelette", minutes: 5, ingredients: ["egg", "butter"])])
    }

    @Test func encodesWithSortedKeys() throws {
        let recipe = Recipe(name: "Omelette", minutes: 5, ingredients: ["egg"])
        #expect(try encodeRecipe(recipe) == #"{"ingredients":["egg"],"minutes":5,"name":"Omelette"}"#)
    }

    @Test func codingKeysMapNames() throws {
        let user = try decodeUser(from: #"{"id": 7, "full_name": "Ada Lovelace", "email_address": null}"#)
        #expect(user == User(id: 7, fullName: "Ada Lovelace", email: nil))
        let withEmail = try decodeUser(from: #"{"id": 8, "full_name": "Lin", "email_address": "lin@example.com"}"#)
        #expect(withEmail.email == "lin@example.com")
    }

    @Test func decodesISO8601Dates() throws {
        let events = try decodeEvents(from: #"[{"title": "WWDC", "date": "2026-06-08T17:00:00Z"}]"#)
        #expect(events.first?.title == "WWDC")
        #expect(events.first?.date == Date(timeIntervalSince1970: 1_780_938_000))
    }

    @Test func countsDays() {
        let start = Date(timeIntervalSince1970: 0)
        let tenDaysLater = start.addingTimeInterval(10 * 86_400 + 3_600)
        #expect(daysBetween(start, tenDaysLater) == 10)
        #expect(daysBetween(tenDaysLater, start) == -10)
    }

    @Test func customDecodingAcceptsNumbersAndStrings() throws {
        #expect(try decodePrices(from: #"[4.99, "2.50", 10]"#) == [Price(cents: 499), Price(cents: 250), Price(cents: 1000)])
        #expect(throws: (any Error).self) { try decodePrices(from: #"["free"]"#) }
    }
}
