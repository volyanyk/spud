import Foundation

struct Recipe: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let summary: String
    let cookMinutes: Int
    let method: CookMethod
    let difficulty: Difficulty
    let tags: [String]
    let servings: Int
    let ingredients: [String]
    let steps: [String]
    let imageName: String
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
