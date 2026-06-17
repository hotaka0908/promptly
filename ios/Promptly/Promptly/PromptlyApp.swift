import SwiftUI

@main
struct PromptlyApp: App {
    @State private var copyCounts = CopyCountStore()

    var body: some Scene {
        WindowGroup {
            GalleryView()
                .environment(copyCounts)
        }
    }
}
