import SwiftUI

struct PromptDetailView: View {
    let prompt: Prompt
    @Environment(\.dismiss) private var dismiss
    @Environment(CopyCountStore.self) private var copyCounts

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                PromptArtView(palette: prompt.palette, seed: prompt.id)
                    .frame(height: 260)
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 8) {
                        Pill(text: "\(prompt.mood.emoji) \(prompt.mood.label)")
                        Pill(text: prompt.model)
                    }
                    Text(prompt.title)
                        .font(.title.bold())
                        .foregroundStyle(.white)
                    HStack(spacing: 10) {
                        Text("by @\(prompt.author)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        HStack(spacing: 4) {
                            Image(systemName: "doc.on.doc.fill")
                                .font(.system(size: 11, weight: .semibold))
                            Text("\(copyCounts.count(for: prompt).copyCountLabel) コピー")
                                .font(.subheadline.weight(.medium))
                        }
                        .foregroundStyle(.white.opacity(0.85))
                    }
                }

                Field(label: "プロンプト", value: prompt.prompt)
                if let n = prompt.negativePrompt {
                    Field(label: "ネガティブプロンプト", value: n)
                }
                if let p = prompt.parameters {
                    Field(label: "パラメータ", value: p, mono: true)
                }

                FlowTags(tags: prompt.tags)

                HStack(spacing: 12) {
                    CopyButton(text: prompt.prompt) { copyCounts.increment(prompt.id) }
                    CopyButton(text: prompt.fullText, label: "全部コピー", prominent: false) {
                        copyCounts.increment(prompt.id)
                    }
                }
                .padding(.top, 4)
            }
            .padding(20)
        }
        .background(Color(hex: "#08080a").ignoresSafeArea())
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { dismiss() } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .toolbarBackground(.hidden, for: .navigationBar)
    }
}

private struct Pill: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.caption)
            .foregroundStyle(.white.opacity(0.9))
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(.white.opacity(0.12), in: Capsule())
    }
}

private struct Field: View {
    let label: String
    let value: String
    var mono: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(label.uppercased())
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.secondary)
                Spacer()
                CopyButton(text: value, label: "コピー", prominent: false)
            }
            Text(value)
                .font(mono ? .system(.subheadline, design: .monospaced) : .subheadline)
                .foregroundStyle(.white.opacity(0.9))
                .frame(maxWidth: .infinity, alignment: .leading)
                .textSelection(.enabled)
        }
        .padding(14)
        .background(.white.opacity(0.04), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(.white.opacity(0.08), lineWidth: 1)
        )
    }
}

private struct FlowTags: View {
    let tags: [String]
    var body: some View {
        FlowLayout(spacing: 8) {
            ForEach(tags, id: \.self) { t in
                Text("#\(t)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 7))
            }
        }
    }
}

/// Minimal wrapping layout for tag chips.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0
        for s in subviews {
            let size = s.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0; y += rowHeight + spacing; rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        return CGSize(width: maxWidth == .infinity ? x : maxWidth, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x: CGFloat = bounds.minX, y: CGFloat = bounds.minY, rowHeight: CGFloat = 0
        for s in subviews {
            let size = s.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX, x > bounds.minX {
                x = bounds.minX; y += rowHeight + spacing; rowHeight = 0
            }
            s.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
