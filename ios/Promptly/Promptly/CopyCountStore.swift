import SwiftUI
import Observation

/// Tracks how many times each prompt has been copied.
/// Displayed count = the prompt's community baseline + this device's copies,
/// persisted across launches via UserDefaults.
@Observable
final class CopyCountStore {
    private var extra: [String: Int]
    private static let key = "copyCounts.v1"

    init() {
        if let data = UserDefaults.standard.data(forKey: Self.key),
           let dict = try? JSONDecoder().decode([String: Int].self, from: data) {
            extra = dict
        } else {
            extra = [:]
        }
    }

    func count(for prompt: Prompt) -> Int {
        prompt.baseCopies + (extra[prompt.id] ?? 0)
    }

    func increment(_ id: String) {
        extra[id, default: 0] += 1
        if let data = try? JSONEncoder().encode(extra) {
            UserDefaults.standard.set(data, forKey: Self.key)
        }
    }
}

extension Int {
    /// "4821" -> "4.8k", "642" -> "642"
    var copyCountLabel: String {
        if self >= 10_000 { return "\(self / 1000)k" }
        if self >= 1_000 {
            let v = Double(self) / 1000
            return String(format: "%.1fk", v)
        }
        return "\(self)"
    }
}
