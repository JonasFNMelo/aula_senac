//
//  aula_senacApp.swift
//  aula_senac
//
//  Created by Francisco Losada on 30/11/26.
//

import SwiftUI
import SwiftData

@main
struct aula_senacApp: App {
    
    var container: ModelContainer {
        
        let schema = Schema([TodoList.self, TodoItem.self])
        
        let config = ModelConfiguration(
            schema: schema,
            cloudKitDatabase: .private("iCloud.JonasMelo.aula-senac")
        )
        
        do {
            return try ModelContainer(for: schema, configurations: config)
        } catch {
            fatalError("Erro ao criar ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
        #if os(macOS)
        .defaultSize(width: 1000, height: 650)
        .windowResizability(.contentMinSize)
        .commands {
            AppCommands()
        }
        #endif

        #if os(macOS)
        Settings {
            SettingsView()
        }

        MenuBarExtra("Lembretes", systemImage: "checklist") {
            MenuBarContent()
        }
        .menuBarExtraStyle(.window)
        .modelContainer(container)
        #endif
    }
}
