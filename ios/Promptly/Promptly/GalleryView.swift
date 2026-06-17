import SwiftUI

struct GalleryView: View {
    @State private var query = ""
    @State private var activeMood: Mood? = nil
    @State private var selected: Prompt? = nil

    private let columns = [GridItem(.adaptive(minimum: 165), spacing: 14)]

    private var filtered: [Prompt] {
        let q = query.trimmingCharacters(in: .whitespaces).lowercased()
        return SampleData.prompts.filter { p in
            if let m = activeMood, p.mood != m { return false }
            if q.isEmpty { return true }
            return p.searchText.contains(q)
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    header

                    SearchField(text: $query)

                    moodChips

                    if filtered.isEmpty {
                        Text("該当するプロンプトが見つかりませんでした。")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 60)
                    } else {
                        LazyVGrid(columns: columns, spacing: 18) {
                            ForEach(filtered) { p in
                                Button { selected = p } label: { PromptCard(prompt: p) }
                                    .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(16)
            }
            .background(Color(hex: "#08080a").ignoresSafeArea())
            .navigationBarHidden(true)
            .sheet(item: $selected) { p in
                NavigationStack { PromptDetailView(prompt: p) }
                    .presentationDragIndicator(.visible)
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 8) {
                    Text("✦")
                        .font(.headline)
                        .frame(width: 34, height: 34)
                        .background(
                            LinearGradient(colors: [Color(hex: "#d946ef"), Color(hex: "#22d3ee")],
                                           startPoint: .topLeading, endPoint: .bottomTrailing),
                            in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                    Text("Promptly")
                        .font(.headline.bold())
                        .foregroundStyle(.white)
                }
                Spacer()
                Text("\(SampleData.prompts.count) prompts")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("好きな雰囲気を見つけて、\nそのままコピー。")
                    .font(.system(size: 26, weight: .heavy))
                    .foregroundStyle(.white)
                Text("気になる作品のプロンプトをタップしてコピー、すぐ自分の生成に使えます。")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var moodChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                Chip(label: "すべて", active: activeMood == nil) { activeMood = nil }
                ForEach(Mood.allCases) { m in
                    Chip(label: "\(m.emoji) \(m.label)", active: activeMood == m) {
                        activeMood = (activeMood == m) ? nil : m
                    }
                }
            }
        }
    }
}

private struct SearchField: View {
    @Binding var text: String
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)
            TextField("雰囲気・タグで検索（例: ネオン, forest）", text: $text)
                .foregroundStyle(.white)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
            if !text.isEmpty {
                Button { text = "" } label: {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(.secondary)
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(.white.opacity(0.1), lineWidth: 1)
        )
    }
}

private struct Chip: View {
    let label: String
    let active: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(active ? .black : .white.opacity(0.85))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    active ? AnyShapeStyle(.white) : AnyShapeStyle(.white.opacity(0.05)),
                    in: Capsule())
                .overlay(Capsule().stroke(.white.opacity(active ? 0 : 0.1), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}
