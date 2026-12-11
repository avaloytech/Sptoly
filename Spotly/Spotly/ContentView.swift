import SwiftUI

enum SpotStyle {
    static let ink = Color.black
    static let muted = Color(red: 0.48, green: 0.51, blue: 0.48)
    static let paper = Color(red: 0.97, green: 0.96, blue: 0.92)
    static let green = Color(red: 0.204, green: 0.455, blue: 0.200)
}

struct ContentView: View {
    @Environment(SpotlyStore.self) private var store

    var body: some View {
        TabView {
            DiscoverView().tabItem {
                Label("Discover", systemImage: "sparkle.magnifyingglass")
            }
            CategoriesView().tabItem {
                Label("Categories", systemImage: "square.grid.2x2.fill")
            }
            SavedView().tabItem { Label("Saved", systemImage: "bookmark.fill") }
            ProfileView().tabItem { Label("Profile", systemImage: "person.crop.circle.fill") }
        }
        .tint(SpotStyle.green)
        .alert(
            "Couldn’t save changes",
            isPresented: Binding(
                get: { store.errorMessage != nil },
                set: { if !$0 { store.clearError() } }
            )
        ) {
            Button("OK") { store.clearError() }
        } message: {
            Text(store.errorMessage ?? "Please try again.")
        }
    }
}
