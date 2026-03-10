//
//  App1App.swift
//  App1
//
//  Created by İrem Atlı on 2.03.2026.
//

import SwiftUI
import SwiftData

@main
struct App1App: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Title.self)
    }
}
