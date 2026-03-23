import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appViewModel: AppViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    QuickStartCard()
                    DailyStatsRow()
                    TodayObjectiveCard()
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
            }
            .background(Color("Background"))
            .navigationTitle("Good morning ✦")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}
