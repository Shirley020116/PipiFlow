import SwiftUI
import Combine

@MainActor
final class AppViewModel: ObservableObject {
    @Published var hasCompletedOnboarding: Bool
    @Published var activeTab: Tab = .home
    @Published var pet: Pet = .snowball
    @Published var achievements: [Achievement] = Achievement.all
    @Published var todayFocusMinutes: Int = 0
    @Published var currentStreak: Int = 0

    private let defaults = UserDefaults.standard

    init() {
        self.hasCompletedOnboarding = defaults.bool(forKey: "hasCompletedOnboarding")
    }

    func completeOnboarding() {
        defaults.set(true, forKey: "hasCompletedOnboarding")
        withAnimation(.easeInOut(duration: 0.5)) {
            hasCompletedOnboarding = true
        }
    }

    func addFocusPoints(_ points: Int) {
        pet.totalPoints += points
        pet.happiness = min(1.0, pet.happiness + Double(points) / 100.0)
        savePet()
    }

    private func savePet() {
        if let encoded = try? JSONEncoder().encode(pet) {
            defaults.set(encoded, forKey: "pet")
        }
    }
}
