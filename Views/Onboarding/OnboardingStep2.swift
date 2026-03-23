import SwiftUI

struct OnboardingStep2: View {
    let onNext: () -> Void

    private let steps: [(icon: String, label: String, description: String)] = [
        ("timer", "Start", "Set your focus duration"),
        ("star.fill", "Earn", "Gain treats per minute"),
        ("pawprint.fill", "Feed", "Level up Snowball"),
    ]

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 12) {
                Text("How It Works")
                    .font(.custom("Sora-Bold", size: 34))
                    .foregroundStyle(Color("Primary"))
                    .tracking(-1)

                Text("Simple, rewarding, and deeply satisfying.")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.6))
            }

            HStack(spacing: 0) {
                ForEach(steps.indices, id: \.self) { index in
                    VStack(spacing: 12) {
                        Circle()
                            .fill(Color("Primary").opacity(0.15))
                            .frame(width: 56, height: 56)
                            .overlay(
                                Image(systemName: steps[index].icon)
                                    .foregroundColor(Color("Primary"))
                            )

                        Text(steps[index].label)
                            .font(.custom("Sora-Bold", size: 14))
                            .foregroundColor(.white)

                        Text(steps[index].description)
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.5))
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)

                    if index < steps.count - 1 {
                        Rectangle()
                            .fill(Color("Primary").opacity(0.3))
                            .frame(height: 1)
                            .frame(width: 24)
                            .offset(y: -24)
                    }
                }
            }
            .padding(.horizontal, 32)

            Spacer()

            Button(action: onNext) {
                Text("Next")
                    .font(.custom("Sora-Bold", size: 17))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(Color("Primary"))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 48)
        }
    }
}
