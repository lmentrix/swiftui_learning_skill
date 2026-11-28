# SwiftUI Tutor: a Claude skill for learning Swift and SwiftUI

A university-style course that runs inside Claude. It works out your level, teaches one
concept at a time with code you can paste into Xcode, sets exercises, reviews your code,
and takes you from Swift basics through UI design to shipping a complete app.

## Install

**Claude Code, with npx** (installs to `~/.claude/skills/swiftui-tutor`):

```bash
npx github:lmentrix/swiftui_learning_skill
```

Install for one project only (`./.claude/skills`):

```bash
npx github:lmentrix/swiftui_learning_skill --project
```

Other options: `--force` (overwrite an existing install), `--dir <path>`,
`--uninstall`, `--help`.

**With the `skills` CLI** (works for Claude Code and other agents that read skills):

```bash
npx skills add lmentrix/swiftui_learning_skill
```

**Claude.ai / Claude desktop:** download `swiftui-tutor.skill` from the
[latest release](https://github.com/lmentrix/swiftui_learning_skill/releases/latest)
and upload it under Settings → Capabilities → Skills.

**By hand:** copy `skills/swiftui-tutor` into `~/.claude/skills/`.

After installing, start a new session and say something like
"I'm new to programming and want to learn SwiftUI."

## What the course covers

| Level | Covers | Ends with |
|---|---|---|
| 0 Setup | Xcode, previews, simulator | "Hello" app |
| 1 Swift language | optionals, closures, structs vs classes, enums, protocols, generics, errors, async/await | a pure-Swift memory game model |
| 2 SwiftUI foundations | views, modifiers, layout, lists, `@State`, `@Binding` | single-screen app |
| 3 Data flow & navigation | `@Observable`, `@Environment`, `@Bindable`, `NavigationStack`, tabs, sheets, forms | multi-screen app |
| 4 UI design | Human Interface Guidelines, typography, color, SF Symbols, Liquid Glass, animation, accessibility, adaptive layouts | an accessible redesign |
| 5 Real apps | concurrency, networking, SwiftData, architecture, Swift Testing | networked app that saves data |
| 6 Advanced & shipping | custom layouts, performance, widgets, App Intents, macOS/watchOS/visionOS, Foundation Models, App Store | capstone on TestFlight |

Lessons target iOS 17+ and Swift 6 by default and mark anything newer (iOS 18, 26, 27)
with its minimum version. The iOS 27 material comes from WWDC26 beta-era sessions, so
check exact signatures in Apple's documentation.

## Layout

```
skills/swiftui-tutor/
├── SKILL.md                 how Claude teaches: placement, lesson format, code review
└── references/
    ├── curriculum.md        syllabus, exercises, projects, rubric, placement quiz
    ├── swift-language.md
    ├── swiftui-core.md      views, layout, state, navigation, old-to-new API table
    ├── design.md            HIG, Liquid Glass, animation, accessibility
    ├── app-development.md   concurrency, networking, SwiftData, testing
    ├── advanced.md          layout, performance, widgets, intents, what's new, shipping
    ├── pitfalls.md          31 common bugs with fixes
    └── sources.md           recommended sources and version history
```

## License

MIT
