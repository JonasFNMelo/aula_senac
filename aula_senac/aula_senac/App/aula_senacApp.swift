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
    let container = SharedModelContainer.make()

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
