import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                heroImage

                VStack(alignment: .leading, spacing: 16) {
                    metadataRow

                    if !recipe.tags.isEmpty {
                        tagsRow
                    }

                    Divider()

                    ingredientsSection

                    Divider()

                    stepsSection
                }
                .padding(.horizontal)
            }
        }
        .navigationTitle(recipe.name)
        .navigationBarTitleDisplayMode(.large)
    }

    private var heroImage: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    colors: [
                        Color(hue: 0.07, saturation: 0.5, brightness: 0.80),
                        Color(hue: 0.12, saturation: 0.4, brightness: 0.65)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(maxWidth: .infinity)
            .frame(height: 280)
            .overlay {
                Image(systemName: "fork.knife")
                    .font(.system(size: 72))
                    .foregroundStyle(.white.opacity(0.7))
            }
    }

    private var metadataRow: some View {
        HStack(spacing: 24) {
            metaStat(icon: "clock", value: "\(recipe.cookMinutes) min")
            metaStat(icon: "person.2.fill", value: "\(recipe.servings) servings")
            metaStat(icon: "chart.bar.fill", value: recipe.difficulty.label)
            metaStat(icon: "flame.fill", value: recipe.method.label)
        }
    }

    private func metaStat(icon: String, value: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    private var tagsRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(recipe.tags, id: \.self) { tag in
                    Text(tag)
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color(.systemGray5), in: Capsule())
                }
            }
        }
    }

    private var ingredientsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Ingredients")
                .font(.title2)
                .fontWeight(.semibold)

            ForEach(recipe.ingredients, id: \.self) { ingredient in
                HStack(alignment: .top, spacing: 8) {
                    Circle()
                        .fill(.secondary)
                        .frame(width: 6, height: 6)
                        .padding(.top, 6)
                    Text(ingredient)
                        .font(.body)
                }
            }
        }
    }

    private var stepsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Steps")
                .font(.title2)
                .fontWeight(.semibold)

            ForEach(Array(recipe.steps.enumerated()), id: \.offset) { index, step in
                HStack(alignment: .top, spacing: 12) {
                    Text("\(index + 1)")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(width: 26, height: 26)
                        .background(Color.accentColor, in: Circle())

                    Text(step)
                        .font(.body)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(.bottom, 32)
    }
}
