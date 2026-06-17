import SwiftUI
import UIKit

/// One-tap copy with inline confirmation + haptic feedback.
struct CopyButton: View {
    let text: String
    var label: String = "プロンプトをコピー"
    var prominent: Bool = true
    /// Called after a successful copy — used to bump the copy count.
    var onCopy: (() -> Void)? = nil

    @State private var copied = false

    var body: some View {
        Button {
            UIPasteboard.general.string = text
            UINotificationFeedbackGenerator().notificationOccurred(.success)
            onCopy?()
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) { copied = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
                withAnimation { copied = false }
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: copied ? "checkmark" : "doc.on.doc")
                    .font(.system(size: 13, weight: .semibold))
                Text(copied ? "コピーしました" : label)
                    .font(.system(size: 14, weight: .semibold))
            }
            .frame(maxWidth: prominent ? .infinity : nil)
            .padding(.vertical, prominent ? 12 : 6)
            .padding(.horizontal, prominent ? 16 : 10)
            .foregroundStyle(foreground)
            .background(background, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
        .buttonStyle(.plain)
    }

    private var foreground: Color {
        if copied { return .white }
        return prominent ? .black : .white
    }

    private var background: Color {
        if copied { return Color(hex: "#10b981") }
        return prominent ? .white : Color.white.opacity(0.14)
    }
}
