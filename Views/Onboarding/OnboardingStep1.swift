import SwiftUI

struct OnboardingStep1: View {
    let onNext: () -> Void
    @State private var glowOpacity: Double = 0.4

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            // Snowball illustration placeholder
            ZStack {
                Circle()
                    .fill(Color("Primary").opacity(0.15))
                    .frame(width: 200, height: 200)
                    .blur(radius: 30)
                    .opacity(glowOpacity)

                Text("⛄")
                    .font(.system(size: 100))
            }
            .onAppear {
                withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                    glowOpacity = 0.8
                }
            }

            VStack(spacing: 16) {
                Text("Meet Snowball")
                    .font(.custom("Sora-Bold", size: 34))
                    .foregroundStyle(Color("Primary"))
                    .tracking(-1)

                Text("Your focus companion is waiting.\nEvery minute you focus helps Snowball grow.")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.6))
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
            }

            Spacer()

            Button(action: onNext) {
                Text("Let's go")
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
