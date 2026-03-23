import Foundation

struct Room: Identifiable, Codable {
    let id: UUID
    var name: String
    var topic: String
    var memberCount: Int
    var members: [RoomMember]

    struct RoomMember: Identifiable, Codable {
        let id: UUID
        var username: String
        var avatarURL: String?
        var currentObjective: String
        var focusDuration: TimeInterval
    }
}
