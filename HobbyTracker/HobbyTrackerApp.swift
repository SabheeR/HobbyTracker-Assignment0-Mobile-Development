import SwiftUI

@main
struct HobbyTrackerApp: App {
    @StateObject private var store = HobbyStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
