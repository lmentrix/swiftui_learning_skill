# 16 · Codable, JSON and Foundation essentials

**Exercises:** `Sources/Exercises/Chapter16_Codable.swift` · **Check:** `swift test --filter Chapter16`

## Why
Nearly every real app talks JSON: web APIs, config files, saved documents.
`Codable` converts between Swift types and JSON with almost no code, and
`Foundation` adds dates, calendars, formatting and data handling.

## Mental model
```
JSON text ──JSONDecoder──▶ Swift values (struct Recipe: Decodable)
Swift values ──JSONEncoder──▶ JSON text (struct Recipe: Encodable)
Codable = Decodable & Encodable
```
If every property's type is `Codable` and the names match the JSON keys, the
compiler writes all the conversion code for you.

## The essentials

```swift
import Foundation

struct Movie: Codable {
    var title: String
    var year: Int
    var rating: Double?          // optional: the key may be missing or null
}

let json = #"[{"title": "Arrival", "year": 2016}]"#   // raw string: no \" escaping
let movies = try JSONDecoder().decode([Movie].self, from: Data(json.utf8))

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
let data = try encoder.encode(movies)
print(String(decoding: data, as: UTF8.self))

// Different names in JSON → CodingKeys
struct Profile: Codable {
    var displayName: String
    enum CodingKeys: String, CodingKey {
        case displayName = "display_name"
    }
}
// …or for consistent snake_case APIs:
let decoder = JSONDecoder()
decoder.keyDecodingStrategy = .convertFromSnakeCase
decoder.dateDecodingStrategy = .iso8601            // "2026-06-08T17:00:00Z"

// Custom decoding when the JSON is messy
struct Flexible: Decodable {
    var value: Int
    init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let number = try? container.decode(Int.self) {
            value = number
        } else {
            value = Int(try container.decode(String.self)) ?? 0
        }
    }
}

// Dates and calendars
let now = Date()
let tomorrow = now.addingTimeInterval(86_400)
var calendar = Calendar(identifier: .gregorian)
calendar.timeZone = TimeZone(identifier: "UTC")!
calendar.dateComponents([.day], from: now, to: tomorrow).day      // 1

// Formatting for people (locale-aware)
now.formatted(date: .abbreviated, time: .shortened)
(0.256).formatted(.percent)                                       // "25.6%" in en_US
(1234.5).formatted(.currency(code: "USD"))
```

When decoding fails, print the error. `DecodingError` tells you the exact key
path and the reason (`keyNotFound`, `typeMismatch`, …).

## Predict
Decoding `{"title": "Arrival"}` into `Movie` (with `year: Int`, non-optional).
Does it succeed?

## Common mistakes
- Making properties non-optional when the API sometimes omits them. Decoding fails entirely.
- Building date strings by hand. Use `ISO8601` strategies and `formatted()`.
- Ignoring the error with `try?` while debugging. Print it; the message is precise.

## Exercises
Decode and encode recipes, map snake_case keys with `CodingKeys`, decode ISO
8601 dates, count days with `Calendar`, and write a custom `init(from:)` that
accepts numbers *or* strings. ★ 1 · ★★ 2–4 · ★★★ 5

## Check yourself
1. What does `Codable` actually mean?
2. Two ways to map `"full_name"` to `fullName`?
3. Where does the date format get configured?

<details><summary>Answers</summary>

1. A typealias for `Decodable & Encodable`.
2. A `CodingKeys` enum, or `keyDecodingStrategy = .convertFromSnakeCase`.
3. On the decoder/encoder: `dateDecodingStrategy` / `dateEncodingStrategy`.
4. (Predict) No. It throws `keyNotFound("year")`.
</details>

**Read more:** Apple docs "Encoding and Decoding Custom Types"; The Swift Programming Language
(the language itself has no Codable chapter; it's in the standard library and Foundation).
