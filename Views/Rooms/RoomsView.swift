import SwiftUI

struct RoomsView: View {
    @State private var searchText: String = ""

    private let sampleRooms: [Room] = [
        Room(id: UUID(), name: "Deep Work Lounge", topic: "General", memberCount: 12, members: []),
        Room(id: UUID(), name: "Code & Coffee", topic: "Programming", memberCount: 8, members: []),
        Room(id: UUID(), name: "Study Hall", topic: "Academics", memberCount: 24, members: []),
        Room(id: UUID(), name: "Design Sprint", topic: "Design", memberCount: 5, members: []),
    ]

    var filteredRooms: [Room] {
        searchText.isEmpty ? sampleRooms : sampleRooms.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(filteredRooms) { room in
                        RoomCard(room: room)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
            }
            .background(Color("Background"))
            .navigationTitle("Study Rooms")
            .searchable(text: $searchText, prompt: "Search rooms...")
        }
    }
}

struct RoomCard: View {
    let room: Room

    var body: some View {
        PremiumCard {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(room.topic.uppercased())
                        .font(.custom("JetBrainsMono-Bold", size: 10))
                        .foregroundColor(Color("Primary").opacity(0.7))
                        .tracking(2)

                    Text(room.name)
                        .font(.custom("Sora-Bold", size: 18))
                        .foregroundColor(.white)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    HStack(spacing: 4) {
                        Circle()
                            .fill(.green)
                            .frame(width: 6, height: 6)
                        Text("\(room.memberCount)")
                            .font(.custom("JetBrainsMono-Bold", size: 14))
                            .foregroundColor(.white)
                    }
                    Text("members")
                        .font(.system(size: 11))
                        .foregroundColor(.white.opacity(0.4))
                }
            }
        }
    }
}
