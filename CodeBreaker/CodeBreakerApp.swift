//
//  CodeBreakerApp.swift
//  CodeBreaker
//
//  Created by Sheng Ma on 2026/1/19.
//

import SwiftUI
import CoreData

@main
struct CodeBreakerApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
