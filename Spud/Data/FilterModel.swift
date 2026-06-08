import Foundation
import Observation

@Observable
final class FilterModel {
    var selectedMethods: Set<CookMethod> = []
    var maxCookMinutes: Int = 120
    var selectedDifficulty: Difficulty? = nil
    var veganOnly: Bool = false
    var glutenFreeOnly: Bool = false

    var isActive: Bool {
        !selectedMethods.isEmpty
            || maxCookMinutes < 120
            || selectedDifficulty != nil
            || veganOnly
            || glutenFreeOnly
    }

    func apply(to recipes: [Recipe]) -> [Recipe] {
        recipes.filter { recipe in
            if !selectedMethods.isEmpty, !selectedMethods.contains(recipe.method) { return false }
            if recipe.cookMinutes > maxCookMinutes { return false }
            if let diff = selectedDifficulty, recipe.difficulty != diff { return false }
            if veganOnly, !recipe.tags.contains("vegan") { return false }
            if glutenFreeOnly, !recipe.tags.contains("gluten-free") { return false }
            return true
        }
    }

    func reset() {
        selectedMethods = []
        maxCookMinutes = 120
        selectedDifficulty = nil
        veganOnly = false
        glutenFreeOnly = false
    }
}
