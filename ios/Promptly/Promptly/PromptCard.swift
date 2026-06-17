import SwiftUI

struct PromptCard: View {
    let prompt: Prompt
    @Environment(CopyCountStore.self) private var copyCounts

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topLeading) {
                PromptArtView(palette: prompt.palette, seed: prompt.id)
                    .aspectRatio(4.0 / 5.0, contentMode: .fill)

                Text("\(prompt.mood.emoji) \(prompt.mood.label)")
                    .font(.caption2)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(.black.opacity(0.45), in: Capsule())
                    .padding(10)

                CopyCountBadge(count: copyCounts.count(for: prompt))
                    .padding(10)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)

                VStack {
                    Spacer()
                    Text(prompt.prompt)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.95))
                        .lineLimit(3)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(10)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(prompt.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text("@\(prompt.author) · \(prompt.model)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 4)
            .padding(.top, 8)
        }
    }
}

/// Small pill showing how many times a prompt has been copied.
struct CopyCountBadge: View {
    let count: Int
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "doc.on.doc.fill")
                .font(.system(size: 9, weight: .semibold))
            Text(count.copyCountLabel)
                .font(.system(size: 11, weight: .semibold))
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .background(.black.opacity(0.45), in: Capsule())
    }
}
