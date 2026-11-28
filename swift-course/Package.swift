// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SwiftCourse",
    platforms: [.macOS(.v14), .iOS(.v17)],
    targets: [
        // Your work goes here: one file per chapter.
        .target(name: "Exercises"),
        // A scratchpad you can run with `swift run Playground`.
        .executableTarget(name: "Playground"),
        // The tests that check your exercises.
        .testTarget(name: "ExercisesTests", dependencies: ["Exercises"]),
    ]
)
