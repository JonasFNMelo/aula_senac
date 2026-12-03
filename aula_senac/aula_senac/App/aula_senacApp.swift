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
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [TodoList.self, TodoItem.self])
    }
}
