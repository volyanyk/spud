import SwiftUI

struct FilterBarView: View {
    var filters: FilterModel

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            GlassEffectContainer {
                HStack(spacing: 8) {
                    methodChips
                    Divider().frame(height: 24)
                    difficultyMenu
                    Divider().frame(height: 24)
                    cookTimeChip
                    Divider().frame(height: 24)
                    tagChip(label: "Vegan", isOn: Binding(
                        get: { filters.veganOnly },
                        set: { filters.veganOnly = $0 }
                    ))
                    tagChip(label: "Gluten-Free", isOn: Binding(
                        get: { filters.glutenFreeOnly },
                        set: { filters.glutenFreeOnly = $0 }
                    ))
                    if filters.isActive {
                        Button("Clear") { filters.reset() }
                            .font(.caption)
                            .foregroundStyle(.red)
                            .padding(.leading, 4)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
        }
    }

    private var methodChips: some View {
        ForEach(CookMethod.allCases) { method in
            let active = filters.selectedMethods.contains(method)
            Button {
                if active { filters.selectedMethods.remove(method) }
                else { filters.selectedMethods.insert(method) }
            } label: {
                Text(method.label)
                    .font(.caption)
                    .fontWeight(active ? .semibold : .regular)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .foregroundStyle(active ? Color.accentColor : .primary)
            }
            .glassEffect(active ? .regular.tint(Color.accentColor.opacity(0.18)) : .regular, in: Capsule())
        }
    }

    private var difficultyMenu: some View {
        Menu {
            Button("Any difficulty") { filters.selectedDifficulty = nil }
            ForEach(Difficulty.allCases) { d in
                Button(d.label) { filters.selectedDifficulty = d }
            }
        } label: {
            HStack(spacing: 4) {
                Text(filters.selectedDifficulty?.label ?? "Difficulty")
                    .font(.caption)
                Image(systemName: "chevron.down")
                    .font(.caption2)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .foregroundStyle(filters.selectedDifficulty != nil ? Color.accentColor : .primary)
        }
        .glassEffect(
            filters.selectedDifficulty != nil
                ? .regular.tint(Color.accentColor.opacity(0.18))
                : .regular,
            in: Capsule()
        )
    }

    private var cookTimeChip: some View {
        Menu {
            Button("Any time") { filters.maxCookMinutes = 120 }
            Button("≤ 30 min") { filters.maxCookMinutes = 30 }
            Button("≤ 45 min") { filters.maxCookMinutes = 45 }
            Button("≤ 60 min") { filters.maxCookMinutes = 60 }
        } label: {
            HStack(spacing: 4) {
                Text(filters.maxCookMinutes < 120 ? "≤ \(filters.maxCookMinutes) min" : "Cook time")
                    .font(.caption)
                Image(systemName: "chevron.down")
                    .font(.caption2)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .foregroundStyle(filters.maxCookMinutes < 120 ? Color.accentColor : .primary)
        }
        .glassEffect(
            filters.maxCookMinutes < 120
                ? .regular.tint(Color.accentColor.opacity(0.18))
                : .regular,
            in: Capsule()
        )
    }

    private func tagChip(label: String, isOn: Binding<Bool>) -> some View {
        Button {
            isOn.wrappedValue.toggle()
        } label: {
            Text(label)
                .font(.caption)
                .fontWeight(isOn.wrappedValue ? .semibold : .regular)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .foregroundStyle(isOn.wrappedValue ? Color.accentColor : .primary)
        }
        .glassEffect(
            isOn.wrappedValue ? .regular.tint(Color.accentColor.opacity(0.18)) : .regular,
            in: Capsule()
        )
    }
}
