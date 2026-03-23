import SwiftUI

struct FocusView: View {
    @EnvironmentObject var appViewModel: AppViewModel
    @StateObject private var timerManager = TimerManager()

    var body: some View {
        ZStack {
            Color("Background").ignoresSafeArea()

            if timerManager.isCompleted {
                FocusMomentView(session: FocusSession(
                    duration: timerManager.elapsedTime,
                    objective: timerManager.objective,
                    pointsEarned: timerManager.pointsEarned
                )) {
                    appViewModel.addFocusPoints(timerManager.pointsEarned)
                    timerManager.reset()
                }
                .transition(.asymmetric(
                    insertion: .scale(scale: 0.8).combined(with: .opacity),
                    removal: .opacity
                ))
            } else {
                VStack(spacing: 48) {
                    Spacer()

                    // Timer display
                    VStack(spacing: 8) {
                        Text(timerManager.formattedTime)
                            .font(.custom("JetBrainsMono-Bold", size: 80))
                            .foregroundColor(.white)
                            .tracking(-2)
                            .monospacedDigit()

                        Text("FOCUS TIME")
                            .font(.custom("JetBrainsMono-Bold", size: 12))
                            .foregroundColor(.white.opacity(0.3))
                            .tracking(4)
                    }

                    // Objective input
                    TextField("What are you working on?", text: $timerManager.objective)
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)

                    Spacer()

                    // Controls
                    HStack(spacing: 24) {
                        Button {
                            HapticsService.impact(.light)
                            timerManager.reset()
                        } label: {
                            Image(systemName: "arrow.counterclockwise")
                                .font(.system(size: 22))
                                .foregroundColor(.white.opacity(0.5))
                                .frame(width: 56, height: 56)
                                .background(Color.white.opacity(0.08))
                                .clipShape(Circle())
                        }

                        Button {
                            if timerManager.isRunning {
                                HapticsService.impact(.light)
                                timerManager.pause()
                            } else {
                                HapticsService.impact(.medium)
                                timerManager.start()
                            }
                        } label: {
                            Image(systemName: timerManager.isRunning ? "pause.fill" : "play.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.black)
                                .frame(width: 80, height: 80)
                                .background(Color("Primary"))
                                .clipShape(Circle())
                                .shadow(color: Color("Primary").opacity(0.4), radius: 20)
                        }

                        Circle()
                            .fill(Color.clear)
                            .frame(width: 56, height: 56)
                    }
                    .padding(.bottom, 60)
                }
            }
        }
        .animation(.spring(response: 0.5), value: timerManager.isCompleted)
    }
}
