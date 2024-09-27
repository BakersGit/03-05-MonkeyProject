

import SwiftUI
import SwiftData

@main
struct Projekt01App: App {
    var body: some Scene {
        
        WindowGroup {
            ContentView()
                .modelContainer(for: [User.self, Item.self, Storage.self])
        }
    }
}
