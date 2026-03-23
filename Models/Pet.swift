import Foundation

struct Pet: Codable {
    var name: String
    var totalPoints: Int
    var happiness: Double // 0.0 - 1.0
    var level: Int

    static let snowball = Pet(name: "Snowball", totalPoints: 0, happiness: 1.0, level: 1)

    var happinessLabel: String {
        switch happiness {
        case 0.8...: return "Thriving"
        case 0.5...: return "Happy"
        case 0.3...: return "Hungry"
        default: return "Sad"
        }
    }
}
