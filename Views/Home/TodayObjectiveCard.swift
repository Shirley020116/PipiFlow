import SwiftUI

struct TodayObjectiveCard: View {
    @EnvironmentObject var appViewModel: AppViewModel
    private let goalMinutes: Int = 120

    private var progress: Double {
        min(1.0, Double(appViewModel.todayFocusMinutes) / Double(goalMinutes))
    }

    var body: some View {
        PremiumCard {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("TODAY'S GOAL")
                        .font(.custom("JetBrainsMono-Bold", size: 11))
                        .foregroundColor(.white.opacity(0.4))
                        .tracking(3)
                    Spacer()
                    Text("\(appViewModel.todayFocusMinutes) / \(goalMinutes)m")
                        .font(.custom("JetBrainsMono-Bold", size: 13))
                        .foregroundColor(Color("Primary"))
                }

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.white.opacity(0.08))
                            .frame(height: 8)

                        RoundedRectangle(cornerRadius: 4)
                            .fill(
                                LinearGradient(
                                    colors: [Color("Primary"), Color("Secondary")],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: geo.size.width * progress, height: 8)
                            .animation(.easeInOut, value: progress)
                    }
                }
                .frame(height: 8)
            }
        }
    }
}
