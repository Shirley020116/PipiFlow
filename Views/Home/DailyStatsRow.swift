import SwiftUI

struct DailyStatsRow: View {
    @EnvironmentObject var appViewModel: AppViewModel

    var body: some View {
        HStack(spacing: 12) {
            StatCard(
                icon: "timer",
                label: "TODAY",
                value: "\(appViewModel.todayFocusMinutes)m"
            )
            StatCard(
                icon: "flame.fill",
                label: "STREAK",
                value: "\(appViewModel.currentStreak)d"
            )
            StatCard(
                icon: "star.fill",
                label: "TREATS",
                value: "\(appViewModel.pet.totalPoints)"
            )
        }
    }
}

struct StatCard: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        GlassCard {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundColor(Color("Primary"))
                    .font(.system(size: 18))

                Text(value)
                    .font(.custom("JetBrainsMono-Bold", size: 22))
                    .foregroundColor(.white)

                Text(label)
                    .font(.custom("JetBrainsMono-Bold", size: 9))
                    .foregroundColor(.white.opacity(0.4))
                    .tracking(2)
            }
            .frame(maxWidth: .infinity)
        }
    }
}
