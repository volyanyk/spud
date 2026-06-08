# Spud

A SwiftUI iOS app for browsing, searching, and filtering potato recipes, styled with iOS 26 Liquid Glass on the functional layer.

## Requirements

- **Xcode 26.0+** — the build uses `.glassEffect()` and `GlassEffectContainer`, which only exist in the iOS 26 SDK
- **iOS 26.0+** deployment target (simulator or physical device)
- macOS with the iOS 26 simulator runtime installed

No third-party dependencies. No accounts, networking, or backend.

## Quick start

```bash
open Spud.xcodeproj
```

Then in Xcode:
1. Pick an iOS 26 simulator (e.g. *iPhone 17*) from the scheme toolbar
2. Press ⌘R to build and run

### Building from the command line

```bash
xcodebuild \
  -project Spud.xcodeproj \
  -target Spud \
  -sdk iphonesimulator \
  CODE_SIGNING_ALLOWED=NO \
  build
```

For a real device, set your team in **Signing & Capabilities** and drop the `CODE_SIGNING_ALLOWED=NO` flag.

## Project layout

```
Spud/
├── SpudApp.swift           App entry point
├── ContentView.swift       Hosts RecipeListView
├── Assets.xcassets/        App icon + accent color
├── Models/
│   └── Recipe.swift        Recipe, CookMethod, Difficulty
├── Data/
│   ├── RecipeStore.swift   @Observable store, decodes bundled JSON
│   ├── FilterModel.swift   @Observable filter state + predicate
│   └── recipes.json        14 hand-written potato recipes
├── Views/
│   ├── RecipeListView.swift   List + search + filter bar wiring
│   ├── RecipeRowView.swift    Thumbnail row in the list
│   ├── RecipeDetailView.swift Hero, ingredients, numbered steps
│   └── FilterBarView.swift    Horizontal glass chip bar
└── Resources/
```

## Architecture

Plain SwiftUI with `@State` and `@Observable`. No view models, no Combine, no third-party state libraries.

- **`RecipeStore`** loads `recipes.json` from the bundle on init. Decode failures log and produce an empty array — the app never crashes on bad data.
- **`FilterModel`** owns multi-select cook methods, max cook time, difficulty, and tag toggles. Filtering is a pure function over `[Recipe]`, so it's trivially testable.
- **`RecipeListView`** combines `searchText` and the `FilterModel` into a single `filteredRecipes` computed property — search runs first, then filters apply.

## Liquid Glass approach

Glass lives on the **functional layer only**, never behind recipe body text:

- `FilterBarView` wraps its chip row in a single `GlassEffectContainer` so the chips blend together correctly. No nested glass.
- Active filter chips use `.glassEffect(.regular.tint(...))` to convey meaning (active state), not decoration.
- `NavigationStack`'s native toolbar and `.searchable`'s field pick up iOS 26 glass automatically.
- Recipe rows and detail text use solid materials/gradients — not glass — so content stays readable.
- Warm gradient placeholders fill in for missing photography and give the glass controls something to refract over.

> **Heads-up on the simulator:** specular highlights and motion only render correctly on physical hardware. The simulator gives a flatter approximation. Do a device pass before judging the visual quality.

## Data model

```swift
struct Recipe: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let summary: String
    let cookMinutes: Int
    let method: CookMethod      // baked, fried, boiled, mashed, roasted, raw
    let difficulty: Difficulty  // easy, medium, hard
    let tags: [String]          // "vegan", "gluten-free", "spicy", "kid-friendly"
    let servings: Int
    let ingredients: [String]
    let steps: [String]
    let imageName: String
}
```

To add a recipe, append a new object to `Spud/Data/recipes.json` — give it a unique UUID, fill in the fields, and the store will pick it up on next launch.

## What's in v1

- Browse a list of 14 potato recipes
- Tap into a full detail view with ingredients and numbered steps
- Search by name, summary, or tags (case-insensitive)
- Combine search with multi-select method chips, cook-time cap, difficulty, and vegan/gluten-free toggles
- Empty state when no recipes match

## Explicitly out of scope (parked for v2)

- Favorites / persistence (will move to SwiftData)
- User-submitted recipes
- Networking, remote DB, accounts
- Larger recipe catalog
- App Store submission
- Real food photography

## Accessibility checklist

Before shipping, verify:

- [ ] **Reduce Transparency** on — the app stays fully usable and legible. If anything breaks, the glass was load-bearing.
- [ ] **Dynamic Type** at the largest accessibility size — rows and steps wrap, no truncation
- [ ] Light + dark mode
- [ ] Empty search and empty filter results both show the `ContentUnavailableView`
- [ ] Physical-device pass for specular highlights and refraction

## Troubleshooting

**"Cannot find 'glassEffect' in scope"** — your deployment target dropped below iOS 26.0. Check **Build Settings → iOS Deployment Target**.

**SourceKit warnings about "Cannot find type 'Recipe' in scope"** when editing individual files outside Xcode (e.g. in VS Code) are false positives. The full module compiles cleanly; run `xcodebuild` to confirm.

**Code signing errors on the CLI** — pass `CODE_SIGNING_ALLOWED=NO` when building for the simulator, or set a development team in Xcode for device builds.
