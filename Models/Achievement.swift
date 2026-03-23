import Foundation

struct Achievement: Identifiable, Codable {
    let id: UUID
    let title: String
    let description: String
    let iconName: String
    var isUnlocked: Bool
    var unlockedDate: Date?

    static let all: [Achievement] = [
        Achievement(id: UUID(), title: "Deep Diver", description: "Complete a 90-minute session", iconName: "water.waves", isUnlocked: false),
        Achievement(id: UUID(), title: "Early Bird", description: "Focus before 8am", iconName: "sunrise.fill", isUnlocked: false),
        Achievement(id: UUID(), title: "Streak Master", description: "7-day focus streak", iconName: "flame.fill", isUnlocked: false),
        Achievement(id: UUID(), title: "Social Butterfly", description: "Join 5 study rooms", iconName: "person.3.fill", isUnlocked: false),
    ]
}
