import SwiftUI

@main
struct Grade3LearningApp: App {
    @StateObject private var store = LocalStore()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .tint(Color(red: 0.25, green: 0.43, blue: 0.94))
        }
    }
}
