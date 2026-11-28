import Testing
@testable import Exercises

@Suite("Chapter 15 — Advanced features")
struct Chapter15Tests {
    @Test func propertyWrapperClamps() {
        var settings = SpeakerSettings()
        #expect(settings.volume == 50)
        settings.volume = 150
        #expect(settings.volume == 100)
        settings.volume = -5
        #expect(settings.volume == 0)
        settings.playbackSpeed = 3
        #expect(settings.playbackSpeed == 2)
    }

    @Test func propertyWrapperClampsInitialValue() {
        struct Loud { @Clamped(0...10) var level = 99 }
        #expect(Loud().level == 10)
    }

    @Test func resultBuilderSupportsIfElseAndFor() {
        let premium = true
        let extras = ["Lyrics", "Offline"]
        let menu = makeList {
            "Home"
            if premium {
                "Downloads"
            } else {
                "Upgrade"
            }
            if !premium {
                "Ads"
            }
            for extra in extras {
                extra
            }
        }
        #expect(menu == ["Home", "Downloads", "Lyrics", "Offline"])
    }

    struct Person { var name: String; var age: Int }

    @Test func keyPaths() {
        let people = [Person(name: "Lin", age: 30), Person(name: "Ada", age: 36), Person(name: "Tim", age: 12)]
        #expect(pluck(sorted(people, by: \.age), \.name) == ["Tim", "Lin", "Ada"])
        #expect(pluck(sorted(people, by: \.name), \.age) == [36, 30, 12])
    }

    @Test func subscripts() {
        var matrix = Matrix(rows: 2, columns: 3)
        matrix[1, 2] = 7.5
        matrix[0, 0] = 1
        #expect(matrix[1, 2] == 7.5)
        #expect(matrix[0, 0] == 1)
        #expect(matrix[0, 2] == 0)
    }

    @Test func operators() {
        var a = Vector2(x: 1, y: 2)
        let b = Vector2(x: 3, y: 4)
        #expect(a + b == Vector2(x: 4, y: 6))
        #expect(b * 2 == Vector2(x: 6, y: 8))
        #expect(-a == Vector2(x: -1, y: -2))
        #expect(a • b == 11)
        a += b
        #expect(a == Vector2(x: 4, y: 6))
    }
}
