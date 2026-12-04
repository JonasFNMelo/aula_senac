//
//  aula_senac_iPhoneApp.swift
//  aula_senac_iPhone
//
//  Created by Jonas Fernando Nascimento Melo on 02/12/26.
//

import SwiftUI
import SwiftData

@main
struct aula_senac_iPhoneApp: App {
    // Mesmo container do app de Mac: mesmo schema e mesmo container do CloudKit.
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
    }
}
