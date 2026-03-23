import SwiftUI

struct OnboardingStep3: View {
    let onComplete: () -> Void

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            ZStack {
                ForEach(0..<4) { i in
                    Circle()
                        .fill(Color("Primary").opacity(0.1))
                        .frame(width: 64, height: 64)
                        .overlay(Text(["🐱", "🐶", "🐼", "⛄"][i]).font(.system(size: 28)))
                        .offset(x: CGFloat([-60, 0, 60, 0][i]), y: CGFloat([0, -50, 0, 50][i]))
                }
            }
            .frame(height: 160)

            VStack(spacing: 16) {
                Text("Study Together")
                    .font(.custom("Sora-Bold", size: 34))
                    .foregroundStyle(Color("Primary"))
                    .tracking(-1)

                Text("Join focus rooms with friends and the global community.\nAccountability makes focus effortless.")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.6))
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
            }

            Spacer()

            Button(action: onComplete) {
                Text("Start Focusing")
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
