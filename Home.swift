import SwiftUI

struct Home: View {
    var body: some View {
        TabView {
            Menu()
                .tabItem {
                    Label("Menu", systemImage: "list.bullet")
                }
            UserProfile()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
    }
}
