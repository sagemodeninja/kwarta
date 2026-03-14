//
//  kwartaApp.swift
//  kwarta
//
//  Created by Gary Antier on 3/11/26.
//

import SwiftUI
import SwiftData

@main
struct kwartaApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [Expense.self])
        }
    }
}
