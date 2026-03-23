import SwiftUI
import Combine

@MainActor
final class TimerManager: ObservableObject {
    @Published var timeRemaining: TimeInterval = 25 * 60
    @Published var isRunning: Bool = false
    @Published var isCompleted: Bool = false
    @Published var selectedDuration: TimeInterval = 25 * 60
    @Published var objective: String = ""

    private var cancellable: AnyCancellable?

    var progress: Double {
        1.0 - (timeRemaining / selectedDuration)
    }

    var formattedTime: String {
        let minutes = Int(timeRemaining) / 60
        let seconds = Int(timeRemaining) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    func start() {
        isRunning = true
        cancellable = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.complete()
                }
            }
    }

    func pause() {
        isRunning = false
        cancellable?.cancel()
    }

    func reset() {
        pause()
        isCompleted = false
        timeRemaining = selectedDuration
    }

    private func complete() {
        pause()
        isCompleted = true
    }

    var elapsedTime: TimeInterval {
        selectedDuration - timeRemaining
    }

    var pointsEarned: Int {
        Int(elapsedTime / 60)
    }
}
