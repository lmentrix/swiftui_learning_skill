// Your scratchpad. Try ideas from the lessons here, then run:
//     swift run Playground
// (In Xcode, pick the "Playground" scheme and press ⌘R.)

let languages = ["Swift", "SwiftUI", "Observation"]
for (index, name) in languages.enumerated() {
    print("\(index + 1). \(name) has \(name.count) letters")
}
