import SwiftUI

@main
struct RakazoSliceApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

struct RootView: View {
    var body: some View {
        TabView {
            InboxScreen()
                .tabItem { Label("Bots", systemImage: "bubble.left.and.bubble.right") }
            SettingsScreen()
                .tabItem { Label("设置", systemImage: "gearshape") }
        }
        .tint(Theme.foreground)
    }
}
