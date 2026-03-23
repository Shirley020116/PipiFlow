import SwiftUI

struct PetView: View {
    @EnvironmentObject var appViewModel: AppViewModel
    @State private var petScale: Double = 1.0

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Snowball
                    ZStack {
                        Circle()
                            .fill(Color("Primary").opacity(0.1))
                            .frame(width: 200, height: 200)
                            .blur(radius: 40)

                        Text("⛄")
                            .font(.system(size: 120))
                            .scaleEffect(petScale)
                            .onAppear {
                                withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                                    petScale = 1.05
                                }
                            }
                    }
                    .frame(height: 220)

                    Text(appViewModel.pet.name)
                        .font(.custom("Sora-Bold", size: 28))
                        .foregroundColor(.white)

                    // Status cards
                    HStack(spacing: 12) {
                        PetStatusCard(
                            icon: "star.fill",
                            label: "TREATS",
                            value: "\(appViewModel.pet.totalPoints)"
                        )
                        PetStatusCard(
                            icon: "heart.fill",
                            label: "MOOD",
                            value: appViewModel.pet.happinessLabel
                        )
                    }
                    .padding(.horizontal, 20)

                    // Happiness bar
                    PremiumCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("HAPPINESS")
                                .font(.custom("JetBrainsMono-Bold", size: 11))
                                .foregroundColor(.white.opacity(0.4))
                                .tracking(3)

                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(Color.white.opacity(0.08))
                                        .frame(height: 8)

                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(LinearGradient(
                                            colors: [Color("Primary"), .pink],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        ))
                                        .frame(width: geo.size.width * appViewModel.pet.happiness, height: 8)
                                }
                            }
                            .frame(height: 8)
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 20)
            }
            .background(Color("Background"))
            .navigationTitle("Snowball")
        }
    }
}

struct PetStatusCard: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        PremiumCard {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundColor(Color("Primary"))
                Text(value)
                    .font(.custom("JetBrainsMono-Bold", size: 20))
                    .foregroundColor(.white)
                Text(label)
                    .font(.custom("JetBrainsMono-Bold", size: 10))
                    .foregroundColor(.white.opacity(0.4))
                    .tracking(2)
            }
            .frame(maxWidth: .infinity)
        }
    }
}
