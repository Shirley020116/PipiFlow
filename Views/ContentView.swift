import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appViewModel: AppViewModel

    var body: some View {
        if appViewModel.hasCompletedOnboarding {
            MainTabView()
        } else {
            OnboardingView()
        }
    }
}
