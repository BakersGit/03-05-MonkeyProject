//
//  Projekt01App.swift
//  Projekt01
//
//  Created by Florian Rhein on 20.09.24.
//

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
