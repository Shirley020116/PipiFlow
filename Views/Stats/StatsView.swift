import SwiftUI
import Charts

struct StatsView: View {
    @EnvironmentObject var appViewModel: AppViewModel

    private let weekData: [(day: String, minutes: Int)] = [
        ("Mon", 45), ("Tue", 90), ("Wed", 30), ("Thu", 120),
        ("Fri", 60), ("Sat", 0), ("Sun", 75)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Focus rhythm chart
                    PremiumCard {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("FOCUS RHYTHM")
                                .font(.custom("JetBrainsMono-Bold", size: 11))
                                .foregroundColor(.white.opacity(0.4))
                                .tracking(3)

                            Chart(weekData, id: \.day) { item in
                                BarMark(
                                    x: .value("Day", item.day),
                                    y: .value("Minutes", item.minutes)
                                )
                                .foregroundStyle(Color("Primary").gradient)
                                .cornerRadius(6)
                            }
                            .frame(height: 150)
                            .chartYAxis {
                                AxisMarks(values: .automatic) { _ in
                                    AxisGridLine().foregroundStyle(Color.white.opacity(0.05))
                                    AxisValueLabel().foregroundStyle(Color.white.opacity(0.3))
                                }
                            }
                            .chartXAxis {
                                AxisMarks { _ in
                                    AxisValueLabel().foregroundStyle(Color.white.opacity(0.4))
                                }
                            }
                        }
                    }

                    // Achievements
                    PremiumCard {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("ACHIEVEMENTS")
                                .font(.custom("JetBrainsMono-Bold", size: 11))
                                .foregroundColor(.white.opacity(0.4))
                                .tracking(3)

                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 80))], spacing: 16) {
                                ForEach(appViewModel.achievements) { achievement in
                                    AchievementBadge(achievement: achievement)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
            }
            .background(Color("Background"))
            .navigationTitle("Statistics")
        }
    }
}

struct AchievementBadge: View {
    let achievement: Achievement

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(achievement.isUnlocked ? Color("Primary").opacity(0.15) : Color.white.opacity(0.04))
                    .frame(width: 60, height: 60)

                Image(systemName: achievement.iconName)
                    .font(.system(size: 24))
                    .foregroundColor(achievement.isUnlocked ? Color("Primary") : .white.opacity(0.2))
            }

            Text(achievement.title)
                .font(.system(size: 10))
                .foregroundColor(achievement.isUnlocked ? .white.opacity(0.8) : .white.opacity(0.2))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
    }
}
