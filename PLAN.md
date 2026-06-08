# Spud — Potato Recipe iOS App: Build Plan for Claude Code

A SwiftUI iOS app that browses, searches, and filters potato-based recipes, styled with iOS 26 Liquid Glass on the functional layer.

This document is the working brief. Build it in the order below. Each phase must compile and run before starting the next. Do not jump ahead to styling before the data and navigation work.

---

## Constraints & Environment

- **Language/Framework:** Swift + SwiftUI only. No UIKit unless a specific feature is impossible in SwiftUI.
- **Minimum deployment target:** iOS 26.0 (required for the `.glassEffect()` Liquid Glass APIs — they will not compile on earlier SDKs).
- **Tooling:** Xcode 26+ for building/running and the simulator. Swift source may be edited in VSCode or via Claude Code, but the build/run/sign loop happens in Xcode.
- **No backend, no accounts, no networking in v1.** All data ships in a local bundled JSON file.
- **Architecture:** Plain SwiftUI with `@State`/`@Observable`. No third-party dependencies. Keep views small and composable.

---

## Data Model

Define this first, before any UI. Put each type in its own file under `Models/`.

```swift
import Foundation

struct Recipe: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let summary: String          // one-line description for the list row
    let cookMinutes: Int
    let method: CookMethod        // baked, fried, boiled, mashed, roasted, raw
    let difficulty: Difficulty    // easy, medium, hard
    let tags: [String]            // "vegan", "gluten-free", "spicy", "kid-friendly"
    let servings: Int
    let ingredients: [String]
    let steps: [String]
    let imageName: String         // asset catalog name; fallback to SF Symbol if missing
}

enum CookMethod: String, Codable, CaseIterable, Identifiable {
    case baked, fried, boiled, mashed, roasted, raw
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
}

enum Difficulty: String, Codable, CaseIterable, Identifiable {
    case easy, medium, hard
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
}
```

Filtering is just array predicates over `[Recipe]` — no database engine needed in v1.

---

## Phases

### Phase 0 — Project scaffold
- Create a new iOS App project (SwiftUI lifecycle), product name `Spud`, deployment target iOS 26.0.
- Set up folder groups: `Models/`, `Views/`, `Data/`, `Resources/`.
- Confirm it builds and shows the default "Hello, world" on the simulator.

### Phase 1 — Data layer
- Add the `Recipe`, `CookMethod`, `Difficulty` types.
- Create `Data/recipes.json` with **12–15 hand-written potato recipes** spanning every `CookMethod` and a mix of tags/difficulties (e.g. classic mashed potatoes, hasselback, potato gnocchi, latkes, aloo gobi, patatas bravas, potato leek soup, rosti, baked sweet-potato fries, gratin dauphinois). Vary `cookMinutes` widely so time filters are meaningful.
- Write a `RecipeStore` (`@Observable`) that decodes the bundled JSON into `[Recipe]` on init. Handle decode failure gracefully (log + empty array, never crash).
- Add a unit test asserting all recipes decode and have non-empty `name`, `ingredients`, `steps`.

### Phase 2 — List + detail (no styling yet)
- `RecipeListView`: a `List` (or `ScrollView` + `LazyVStack`) of rows showing image thumbnail, name, summary, cook time, difficulty.
- `RecipeDetailView`: pushed via `NavigationStack`. Shows hero image, metadata, ingredients list, numbered steps.
- Get this fully working and navigable with plain default styling first.

### Phase 3 — Search
- Add `.searchable` to the list, bound to a `searchText` state.
- Filter by name + summary + tags, case-insensitive.

### Phase 4 — Filters
- A filter bar above the list with controls for: `CookMethod` (multi-select chips), max cook time (slider or stepped picker), `Difficulty`, and a couple of tag toggles (vegan, gluten-free).
- Combine all active filters + search text into a single computed `filteredRecipes` property. Empty state when nothing matches.
- Keep filter state in the store or a dedicated `@Observable` filter model so it's testable.
- Add tests for the filtering logic (given filters X, expect recipe subset Y).

### Phase 5 — Liquid Glass styling (the "beautiful UI")
Apply glass to the **functional layer only** — never behind recipe body text.

- Apply `.glassEffect()` to: the filter chips/bar, the floating search affordance, and any toolbar/nav buttons. Native toolbars/tab bars pick up glass automatically on iOS 26 — lean on those.
- Group adjacent glass controls (e.g. the filter chip row) inside a single `GlassEffectContainer` so they blend correctly. Do not nest glass inside glass.
- Use `.glassEffect(.regular.tint(...))` sparingly and only to convey meaning (e.g. an active filter), not decoration.
- Recipe cards and detail text get **solid/standard material backgrounds**, not glass, to stay readable.
- Use a rich image-led layout so the glass controls have content to refract over (potato photography or warm gradient placeholders).
- Add `.glassEffectID(_:in:)` morphing only if a filter control genuinely animates into another; otherwise skip it.

### Phase 6 — Polish & correctness
- Test with **Reduce Transparency** enabled: the app must remain fully usable and legible (if it breaks, the glass was load-bearing — fix it).
- Verify Dynamic Type, light/dark mode, and an empty-search state.
- Reminder: specular highlights and motion only render correctly on **physical hardware**, not the simulator — do a device pass before judging the look.

---

## Definition of done (v1)
Browse a list of potato recipes, tap into full detail, search by name, and combine multiple filters — all wrapped in a clean Liquid-Glass-styled control layer that degrades gracefully with Reduce Transparency.

## Explicitly out of scope for v1 (park as v2)
Favorites/persistence (move to SwiftData), user-submitted recipes, networking/remote DB, accounts, larger recipe catalog, App Store submission.

---

## Notes for the agent
- After each phase, stop and report build status before continuing.
- Prefer many small SwiftUI view files over a few large ones.
- Never use HTML `<form>` patterns — this is native SwiftUI.
- If a glass API doesn't compile, first check the deployment target is iOS 26.0, not the API usage.
