import Foundation
import Observation

@Observable
final class RecipeStore {
    private(set) var recipes: [Recipe] = []

    init() {
        load()
    }

    private func load() {
        guard let url = Bundle.main.url(forResource: "recipes", withExtension: "json") else {
            print("RecipeStore: recipes.json not found in bundle")
            return
        }
        do {
            let data = try Data(contentsOf: url)
            recipes = try JSONDecoder().decode([Recipe].self, from: data)
        } catch {
            print("RecipeStore: decode failed — \(error)")
        }
    }
}
