import SwiftUI

struct FocusMomentView: View {
    let session: FocusSession
    let onDismiss: () -> Void

    @State private var printProgress: Double = 0
    @State private var showStamp: Bool = false

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            // Polaroid card
            VStack(spacing: 0) {
                // Photo area
                ZStack {
                    Rectangle()
                        .fill(Color("Primary").opacity(0.08))
                        .frame(height: 220)

                    VStack(spacing: 8) {
                        Text("⛄")
                            .font(.system(size: 64))
                        Text(session.objective.isEmpty ? "Deep Work" : session.objective)
                            .font(.custom("Sora-Bold", size: 16))
                            .foregroundColor(.white.opacity(0.8))
                            .multilineTextAlignment(.center)
                    }

                    // Stamp
                    if showStamp {
                        Text("GOAL\nMET")
                            .font(.custom("JetBrainsMono-Bold", size: 20))
                            .foregroundColor(Color("Primary"))
                            .multilineTextAlignment(.center)
                            .padding(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 4)
                                    .stroke(Color("Primary"), lineWidth: 3)
                            )
                            .rotationEffect(.degrees(-12))
                            .transition(.scale(scale: 2).combined(with: .opacity))
                    }
                }

                // Caption area
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(session.date.formatted(date: .abbreviated, time: .omitted))
                            .font(.custom("JetBrainsMono-Bold", size: 11))
                            .foregroundColor(.black.opacity(0.5))

                        Text("\(session.durationInMinutes) min · +\(session.pointsEarned) treats")
                            .font(.custom("JetBrainsMono-Bold", size: 13))
                            .foregroundColor(.black)
                    }
                    Spacer()
                    Text("FocusPet")
                        .font(.custom("Sora-Bold", size: 13))
                        .foregroundColor(.black.opacity(0.4))
                }
                .padding(16)
                .background(Color.white)
            }
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .shadow(color: .black.opacity(0.5), radius: 40, y: 20)
            .padding(.horizontal, 48)
            .rotation3DEffect(.degrees(Double(1 - printProgress) * -5), axis: (x: 1, y: 0, z: 0))
            .offset(y: (1 - printProgress) * 60)
            .opacity(printProgress)

            VStack(spacing: 8) {
                Text("+\(session.pointsEarned) treats earned!")
                    .font(.custom("Sora-Bold", size: 20))
                    .foregroundColor(Color("Primary"))

                Text("Snowball is happy!")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.5))
            }

            Spacer()

            Button(action: onDismiss) {
                Text("Continue")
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
        .onAppear {
            HapticsService.success()
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7)) {
                printProgress = 1.0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                withAnimation(.spring(response: 0.4)) {
                    showStamp = true
                }
            }
        }
    }
}
