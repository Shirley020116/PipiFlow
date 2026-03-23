import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appViewModel: AppViewModel
    @State private var currentStep: Int = 0

    var body: some View {
        ZStack {
            Color("Background").ignoresSafeArea()

            TabView(selection: $currentStep) {
                OnboardingStep1(onNext: { currentStep = 1 })
                    .tag(0)
                OnboardingStep2(onNext: { currentStep = 2 })
                    .tag(1)
                OnboardingStep3(onComplete: appViewModel.completeOnboarding)
                    .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: currentStep)
        }
    }
}
