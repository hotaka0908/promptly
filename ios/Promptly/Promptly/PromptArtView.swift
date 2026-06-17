import SwiftUI

extension Color {
    init(hex: String) {
        let s = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var v: UInt64 = 0
        Scanner(string: s).scanHexInt64(&v)
        let r, g, b: Double
        if s.count == 6 {
            r = Double((v >> 16) & 0xFF) / 255
            g = Double((v >> 8) & 0xFF) / 255
            b = Double(v & 0xFF) / 255
        } else {
            r = 0; g = 0; b = 0
        }
        self.init(.sRGB, red: r, green: g, blue: b, opacity: 1)
    }
}

private func seedHash(_ seed: String) -> UInt64 {
    var h: UInt64 = 2166136261
    for byte in seed.utf8 {
        h ^= UInt64(byte)
        h = h &* 16777619
    }
    return h
}

/// A self-contained "atmosphere" thumbnail rendered from the prompt palette.
struct PromptArtView: View {
    let palette: [String]
    let seed: String

    var body: some View {
        let base = Color(hex: palette[safe: 0] ?? "#111111")
        let mid = Color(hex: palette[safe: 1] ?? "#444444")
        let accent = Color(hex: palette[safe: 2] ?? "#999999")
        let h = seedHash(seed)
        let p1 = UnitPoint(x: 0.2 + Double(h % 60) / 100.0, y: 0.15 + Double((h >> 2) % 50) / 100.0)
        let p2 = UnitPoint(x: 0.3 + Double((h >> 4) % 60) / 100.0, y: 0.4 + Double((h >> 6) % 55) / 100.0)
        let angle = Double(h % 360)

        GeometryReader { geo in
            let dim = max(geo.size.width, geo.size.height)
            ZStack {
                base
                RadialGradient(colors: [accent.opacity(0.85), .clear],
                               center: p1, startRadius: 0, endRadius: dim * 0.75)
                RadialGradient(colors: [mid.opacity(0.9), .clear],
                               center: p2, startRadius: 0, endRadius: dim * 0.85)
                LinearGradient(colors: [base.opacity(0), mid.opacity(0.35)],
                               startPoint: .top, endPoint: .bottom)
                // sweeping light band
                LinearGradient(colors: [.clear, accent.opacity(0.22), .clear],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
                    .rotationEffect(.degrees(angle))
                    .blendMode(.screen)
                // bottom vignette for legibility
                LinearGradient(colors: [.black.opacity(0.55), .clear],
                               startPoint: .bottom, endPoint: .center)
            }
            .compositingGroup()
        }
    }
}

extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
