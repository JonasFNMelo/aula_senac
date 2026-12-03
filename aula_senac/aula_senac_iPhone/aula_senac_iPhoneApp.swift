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
    let container = SharedModelContainer.make()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
}
