import Foundation
import SwiftData

@Model
final class FocusSession {
    var id: UUID
    var date: Date
    var duration: TimeInterval // in seconds
    var objective: String
    var pointsEarned: Int
    var polaroidImageData: Data?

    init(date: Date = .now, duration: TimeInterval, objective: String = "", pointsEarned: Int = 0) {
        self.id = UUID()
        self.date = date
        self.duration = duration
        self.objective = objective
        self.pointsEarned = pointsEarned
    }

    var durationInMinutes: Int {
        Int(duration / 60)
    }
}
