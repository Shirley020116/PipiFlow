import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var appViewModel: AppViewModel

    var body: some View {
        TabView(selection: $appViewModel.activeTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)

            FocusView()
                .tabItem {
                    Label("Focus", systemImage: "timer")
                }
                .tag(Tab.focus)

            PetView()
                .tabItem {
                    Label("Pet", systemImage: "pawprint.fill")
                }
                .tag(Tab.pet)

            RoomsView()
                .tabItem {
                    Label("Rooms", systemImage: "person.3.fill")
                }
                .tag(Tab.rooms)

            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.fill")
                }
                .tag(Tab.stats)
        }
        .accentColor(Color("Primary"))
        .background(Color("Background"))
    }
}

enum Tab {
    case home, focus, pet, rooms, stats
}
