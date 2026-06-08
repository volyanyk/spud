import SwiftUI

struct RecipeListView: View {
    @State private var store = RecipeStore()
    @State private var filters = FilterModel()
    @State private var searchText = ""

    private var filteredRecipes: [Recipe] {
        var results = store.recipes

        if !searchText.isEmpty {
            let query = searchText.lowercased()
            results = results.filter { recipe in
                recipe.name.lowercased().contains(query)
                    || recipe.summary.lowercased().contains(query)
                    || recipe.tags.contains { $0.lowercased().contains(query) }
            }
        }

        return filters.apply(to: results)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                FilterBarView(filters: filters)
                Divider()

                Group {
                    if filteredRecipes.isEmpty {
                        ContentUnavailableView(
                            "No Recipes Found",
                            systemImage: "magnifyingglass",
                            description: Text("Try adjusting your search or filters.")
                        )
                    } else {
                        List(filteredRecipes) { recipe in
                            NavigationLink(value: recipe) {
                                RecipeRowView(recipe: recipe)
                            }
                        }
                        .listStyle(.plain)
                    }
                }
            }
            .navigationTitle("Spud")
            .searchable(text: $searchText, prompt: "Search recipes")
            .navigationDestination(for: Recipe.self) { recipe in
                RecipeDetailView(recipe: recipe)
            }
        }
    }
}

#Preview {
    RecipeListView()
}
