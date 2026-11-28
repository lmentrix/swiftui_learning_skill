// Chapter 16 — Codable, JSON and Foundation essentials
// Lesson: Lessons/16-codable.md      Tests: swift test --filter Chapter16

import Foundation

/// A small error used by the placeholders below.
struct NotImplemented: Error {}

/// 1. Automatic Codable: property names match the JSON keys.
struct Recipe: Codable, Equatable {
    var name: String
    var minutes: Int
    var ingredients: [String]
}

/// Decode a JSON array of recipes.
func decodeRecipes(from json: String) throws -> [Recipe] {
    // TODO: write your code here
    throw NotImplemented()
}

/// Encode one recipe as compact JSON with keys in alphabetical order:
/// {"ingredients":["egg"],"minutes":5,"name":"Omelette"}
func encodeRecipe(_ recipe: Recipe) throws -> String {
    // TODO: write your code here
    throw NotImplemented()
}

/// 2. JSON keys that don't match Swift names: map them with CodingKeys.
/// JSON: {"id": 7, "full_name": "Ada Lovelace", "email_address": null}
struct User: Decodable, Equatable {
    var id: Int
    var fullName: String
    var email: String?

    // TODO: add CodingKeys so fullName ↔ "full_name" and email ↔ "email_address"
}

func decodeUser(from json: String) throws -> User {
    return try JSONDecoder().decode(User.self, from: Data(json.utf8))
}

/// 3. Dates. JSON: [{"title": "WWDC", "date": "2026-06-08T17:00:00Z"}]
struct Event: Codable, Equatable {
    var title: String
    var date: Date
}

/// Decode events whose dates are ISO 8601 strings.
func decodeEvents(from json: String) throws -> [Event] {
    // TODO: write your code here
    throw NotImplemented()
}

/// 4. Whole days from `start` to `end`, in UTC (negative if `end` is earlier).
/// Hint: a Gregorian `Calendar` with its timeZone set to UTC, and
/// `dateComponents([.day], from:to:)`.
func daysBetween(_ start: Date, _ end: Date) -> Int {
    // TODO: write your code here
    return 0
}

/// 5. Custom decoding. Some APIs send a price as a number (4.99), others as a
/// string ("4.99"). Accept both and store whole cents (499).
struct Price: Decodable, Equatable {
    var cents: Int

    init(cents: Int) { self.cents = cents }

    init(from decoder: any Decoder) throws {
        // TODO: write your code here
        throw NotImplemented()
    }
}

func decodePrices(from json: String) throws -> [Price] {
    return try JSONDecoder().decode([Price].self, from: Data(json.utf8))
}
