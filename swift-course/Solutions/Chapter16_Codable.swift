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
    // SOLUTION-BEGIN
    return try JSONDecoder().decode([Recipe].self, from: Data(json.utf8))
    // SOLUTION-END: throw NotImplemented()
}

/// Encode one recipe as compact JSON with keys in alphabetical order:
/// {"ingredients":["egg"],"minutes":5,"name":"Omelette"}
func encodeRecipe(_ recipe: Recipe) throws -> String {
    // SOLUTION-BEGIN
    let encoder = JSONEncoder()
    encoder.outputFormatting = [.sortedKeys]
    return String(decoding: try encoder.encode(recipe), as: UTF8.self)
    // SOLUTION-END: throw NotImplemented()
}

/// 2. JSON keys that don't match Swift names: map them with CodingKeys.
/// JSON: {"id": 7, "full_name": "Ada Lovelace", "email_address": null}
struct User: Decodable, Equatable {
    var id: Int
    var fullName: String
    var email: String?

    // SOLUTION-BEGIN
    enum CodingKeys: String, CodingKey {
        case id
        case fullName = "full_name"
        case email = "email_address"
    }
    // SOLUTION-END: // TODO: add CodingKeys so fullName ↔ "full_name" and email ↔ "email_address"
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
    // SOLUTION-BEGIN
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .iso8601
    return try decoder.decode([Event].self, from: Data(json.utf8))
    // SOLUTION-END: throw NotImplemented()
}

/// 4. Whole days from `start` to `end`, in UTC (negative if `end` is earlier).
/// Hint: a Gregorian `Calendar` with its timeZone set to UTC, and
/// `dateComponents([.day], from:to:)`.
func daysBetween(_ start: Date, _ end: Date) -> Int {
    // SOLUTION-BEGIN
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "UTC")!
    return calendar.dateComponents([.day], from: start, to: end).day ?? 0
    // SOLUTION-END: return 0
}

/// 5. Custom decoding. Some APIs send a price as a number (4.99), others as a
/// string ("4.99"). Accept both and store whole cents (499).
struct Price: Decodable, Equatable {
    var cents: Int

    init(cents: Int) { self.cents = cents }

    init(from decoder: any Decoder) throws {
        // SOLUTION-BEGIN
        let container = try decoder.singleValueContainer()
        let amount: Double
        if let number = try? container.decode(Double.self) {
            amount = number
        } else {
            let text = try container.decode(String.self)
            guard let parsed = Double(text) else {
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "Not a price: \(text)")
            }
            amount = parsed
        }
        cents = Int((amount * 100).rounded())
        // SOLUTION-END: throw NotImplemented()
    }
}

func decodePrices(from json: String) throws -> [Price] {
    return try JSONDecoder().decode([Price].self, from: Data(json.utf8))
}
