import SwiftUI

struct RecipeRowView: View {
    let recipe: Recipe

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 10)
                .fill(
                    LinearGradient(
                        colors: [Color(hue: 0.08, saturation: 0.4, brightness: 0.85),
                                 Color(hue: 0.12, saturation: 0.3, brightness: 0.75)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 56, height: 56)
                .overlay {
                    Image(systemName: "fork.knife")
                        .foregroundStyle(.white.opacity(0.9))
                        .font(.system(size: 22))
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(recipe.name)
                    .font(.headline)

                Text(recipe.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                HStack(spacing: 8) {
                    Label("\(recipe.cookMinutes) min", systemImage: "clock")
                    Label(recipe.difficulty.label, systemImage: "chart.bar.fill")
                    Label(recipe.method.label, systemImage: "flame.fill")
                }
                .font(.caption)
                .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 4)
    }
}
