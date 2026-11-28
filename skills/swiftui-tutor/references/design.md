# UI Design in SwiftUI

Level 4. How to make apps that look and feel native, beautiful and accessible.

## Contents
1. Design principles (HIG)
2. Typography
3. Color and materials
4. SF Symbols
5. Liquid Glass (iOS 26+)
6. Spacing and layout rhythm
7. Animation and motion
8. Gestures and haptics
9. Accessibility
10. Adaptivity
11. Localization
12. Design review checklist

---

## 1. Design principles (HIG)

Apple's Human Interface Guidelines (developer.apple.com/design/human-interface-guidelines)
are the primary source. Teach the three ideas behind the current design language:

- **Hierarchy** — controls and chrome float above content and recede; content leads.
- **Harmony** — shapes, corner radii and motion agree with the hardware and the system.
- **Consistency** — use system components so the app adapts with each OS release for
  free (Dynamic Type, dark mode, Liquid Glass, accessibility).

Practical rule: if a system component exists (`List`, `Form`, `Toolbar`, `TabView`,
`Menu`, `Picker`, `searchable`), start with it. Custom UI is for the app's unique
content, not for re-creating a navigation bar.

## 2. Typography

```swift
Text("Title").font(.largeTitle.bold())
Text("Section").font(.headline)
Text("Body copy that wraps").font(.body)
Text("Metadata").font(.caption).foregroundStyle(.secondary)
Text("42").font(.system(.title, design: .rounded)).monospacedDigit()
Text("Wide").font(.title.width(.expanded))
```

- Use text styles (`.body`, `.headline`, …) so Dynamic Type works. For a custom font:
  `.font(.custom("Avenir Next", size: 17, relativeTo: .body))`.
- Scale non-text sizes with `@ScaledMetric(relativeTo: .body) private var iconSize = 24`.
- Hierarchy comes from weight and color (`.secondary`, `.tertiary`) more than size.
- Test at the largest accessibility size; let text wrap, and switch `HStack` to
  `VStack` with `ViewThatFits` or `dynamicTypeSize.isAccessibilitySize`.

## 3. Color and materials

```swift
.foregroundStyle(.primary)          // adapts to light/dark
.foregroundStyle(.secondary)
.background(.background)            // system background
.background(.regularMaterial)       // blur material
.tint(.indigo)                      // app accent; set once high in the tree
Color("BrandPrimary")               // asset catalog color with light/dark variants
.fill(.blue.gradient)               // subtle system gradient
```

- Semantic colors adapt to dark mode and increased contrast automatically.
- Text contrast: at least 4.5:1 for body text (WCAG AA); check both appearances.
- Never convey meaning by color alone — pair with a symbol or text.
- `MeshGradient` (iOS 18+) for rich backgrounds; use sparingly behind content.

## 4. SF Symbols

```swift
Image(systemName: "heart.fill")
    .symbolRenderingMode(.multicolor)
Image(systemName: "wifi", variableValue: 0.6)
Image(systemName: "bell")
    .symbolEffect(.bounce, value: notificationCount)          // iOS 17
Label("Downloads", systemImage: "arrow.down.circle")
Image(systemName: "checkmark.circle")
    .contentTransition(.symbolEffect(.replace))
```

Use the SF Symbols app (free from Apple) to browse names and check availability per OS.

## 5. Liquid Glass (iOS 26+, macOS 26+, all 2025 platforms)

Liquid Glass is the system material introduced at WWDC25. Standard bars, tab bars,
toolbars, sheets, menus and controls adopt it automatically when built with the
current SDK — the first lesson is "rebuild and remove custom backgrounds that fight it".

Custom glass for your own floating controls:

```swift
@available(iOS 26, *)
struct FloatingControls: View {
    @Namespace private var glass
    @State private var expanded = false

    var body: some View {
        GlassEffectContainer(spacing: 20) {          // nearby glass shapes blend/morph
            HStack(spacing: 20) {
                Button { expanded.toggle() } label: {
                    Image(systemName: expanded ? "xmark" : "plus")
                        .frame(width: 44, height: 44)
                }
                .glassEffect(.regular.interactive(), in: .circle)
                .glassEffectID("toggle", in: glass)

                if expanded {
                    Image(systemName: "camera")
                        .frame(width: 44, height: 44)
                        .glassEffect(.regular.tint(.orange).interactive(), in: .circle)
                        .glassEffectID("camera", in: glass)
                }
            }
        }
        .animation(.bouncy, value: expanded)
    }
}
```

Also: `.buttonStyle(.glass)` and `.buttonStyle(.glassProminent)`,
`ToolbarSpacer` to group toolbar items, `.tabBarMinimizeBehavior(.onScrollDown)`,
`.tabViewBottomAccessory { }`, `.backgroundExtensionEffect()` for imagery behind a
sidebar, `.scrollEdgeEffectStyle(_:for:)`.

Design guidance to teach:
- Glass is for the **navigation/control layer**, not for content (don't make list rows
  or cards glass).
- Don't stack glass on glass; group with `GlassEffectContainer`.
- Respect Reduce Transparency / Increase Contrast — system glass handles them; custom
  backgrounds you add may not.
- Gate with `if #available(iOS 26, *)` when the deployment target is lower, and fall
  back to `.background(.regularMaterial, in: .capsule)`.

## 6. Spacing and layout rhythm

- Prefer default `padding()` and stack spacing; the system picks platform-appropriate
  values. When you choose numbers, use a scale (4, 8, 12, 16, 24, 32).
- Use concentric corner radii: inner radius = outer radius − padding. iOS 26 adds
  `ConcentricRectangle`, which matches its container's corners for you.
- Align text on leading edges; avoid centring long text.
- Touch targets at least 44×44 pt (`.contentShape(.rect)` to enlarge tap areas).

## 7. Animation and motion

```swift
@State private var isExpanded = false

// Explicit: animate the effects of a state change
Button("Toggle") { withAnimation(.spring(duration: 0.4, bounce: 0.3)) { isExpanded.toggle() } }

// Implicit: animate this view when `value` changes
RoundedRectangle(cornerRadius: isExpanded ? 40 : 12)
    .frame(height: isExpanded ? 300 : 100)
    .animation(.smooth, value: isExpanded)

// Insert/remove
if isExpanded { DetailView().transition(.move(edge: .bottom).combined(with: .opacity)) }

// Multi-step
Image(systemName: "star.fill")
    .phaseAnimator([1.0, 1.4, 1.0], trigger: likes) { view, scale in
        view.scaleEffect(scale)
    }
```

- `matchedGeometryEffect(id:in:)` for shared-element moves within one screen.
- Navigation zoom (iOS 18+): `.matchedTransitionSource(id: item.id, in: ns)` on the
  source and `.navigationTransition(.zoom(sourceID: item.id, in: ns))` on the destination.
- `KeyframeAnimator` for choreographed, multi-track motion.
- `.contentTransition(.numericText())` for counting numbers.
- Respect `@Environment(\.accessibilityReduceMotion)`: replace large movement with fades.
- Good motion is quick (0.2–0.5 s), interruptible (springs are), and explains change.

## 8. Gestures and haptics

```swift
@State private var offset: CGSize = .zero
@State private var saved = 0

Circle()
    .frame(width: 80)
    .offset(offset)
    .gesture(
        DragGesture()
            .onChanged { offset = $0.translation }
            .onEnded { _ in withAnimation(.bouncy) { offset = .zero } }
    )

Button("Save") { saved += 1 }
    .sensoryFeedback(.success, trigger: saved)      // iOS 17
```

Every custom gesture needs an accessible alternative (a button or
`.accessibilityAction`).

## 9. Accessibility

```swift
Image(systemName: "heart.fill")
    .accessibilityLabel("Favorite")
HStack { Image(systemName: "star.fill"); Text("4.5") }
    .accessibilityElement(children: .combine)
Button { } label: { Image(systemName: "trash") }
    .accessibilityLabel("Delete")
    .accessibilityHint("Removes this recipe")
Slider(value: $volume)
    .accessibilityValue("\(Int(volume * 100)) percent")
Text("Decorative").accessibilityHidden(true)
.accessibilityAddTraits(.isHeader)
.accessibilityAction(named: "Mark done") { markDone() }
```

Testing routine to teach: turn on VoiceOver and navigate every screen; Accessibility
Inspector in Xcode (audit); previews at `.dynamicTypeSize(.accessibility3)`; Smart
Invert; Reduce Motion; Increase Contrast; Voice Control ("show names").

## 10. Adaptivity

```swift
@Environment(\.horizontalSizeClass) private var sizeClass

var body: some View {
    let layout = sizeClass == .compact ? AnyLayout(VStackLayout()) : AnyLayout(HStackLayout())
    layout { Sidebar(); Content() }
}
```

- Use size classes and available space, not device idiom. iPad apps run in resizable
  windows (iPadOS 26), and in iOS 27 iPhone apps are resizable too (iPhone Mirroring,
  iPhone apps on iPad) — Xcode 27 previews have resize handles to test this.
- `ViewThatFits`, `containerRelativeFrame` and `Grid` adapt without branching.
- Test: iPhone SE size, Pro Max, landscape, iPad split view, largest Dynamic Type.

## 11. Localization

- `Text("Welcome")` is already a `LocalizedStringKey`; Xcode collects strings into a
  String Catalog (`Localizable.xcstrings`) on build.
- Interpolation pluralizes via the catalog: `Text("\(count) items")`.
- Use `Text(date, format: .dateTime.day().month())`, `.formatted()`, `.currency(code:)`
  — never hand-build dates or numbers.
- Leading/trailing (not left/right) so right-to-left languages work; preview with
  `.environment(\.layoutDirection, .rightToLeft)`.

## 12. Design review checklist

Use this to critique any screen (the student's or a screenshot):

1. Is the primary action obvious within one second?
2. Is there one clear visual hierarchy (title → content → metadata)?
3. Are system components used where they exist?
4. Do text styles scale with Dynamic Type, including AX sizes, without truncation?
5. Does it work in dark mode and with Increase Contrast?
6. Are all icon-only buttons labelled for VoiceOver?
7. Are touch targets ≥ 44 pt and spacing consistent?
8. Is color ever the only signal?
9. Does it adapt to iPad / landscape / a narrow window?
10. Is motion purposeful, quick, and reduced with Reduce Motion?
11. Empty, loading and error states designed, not blank?
12. Do custom glass/material effects stay in the control layer?
