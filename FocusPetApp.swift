import SwiftUI
import SwiftData

@main
struct FocusPetApp: App {
    @StateObject private var appViewModel = AppViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appViewModel)
                .preferredColorScheme(.dark)
        }
        .modelContainer(for: [FocusSession.self])
    }
}
