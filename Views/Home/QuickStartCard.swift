import SwiftUI

struct QuickStartCard: View {
    @EnvironmentObject var appViewModel: AppViewModel

    var body: some View {
        PremiumCard {
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("READY TO FOCUS")
                            .font(.custom("JetBrainsMono-Bold", size: 11))
                            .foregroundColor(Color("Primary").opacity(0.7))
                            .tracking(3)

                        Text("Start a session")
                            .font(.custom("Sora-Bold", size: 24))
                            .foregroundColor(.white)
                            .tracking(-0.5)
                    }
                    Spacer()
                    Text("⛄")
                        .font(.system(size: 44))
                }

                Button {
                    HapticsService.impact(.medium)
                    appViewModel.activeTab = .focus
                } label: {
                    Label("Quick Start — 25 min", systemImage: "play.fill")
                        .font(.custom("Sora-Bold", size: 15))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color("Primary"))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
        }
    }
}
