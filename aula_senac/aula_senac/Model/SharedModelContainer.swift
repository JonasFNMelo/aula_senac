//
//  SharedModelContainer.swift
//  aula_senac
//
//  Compartilhado entre os targets do Mac e do iPhone.
//  Os dois apps precisam usar o MESMO schema e o MESMO container do CloudKit
//  para enxergarem os mesmos dados.
//

import SwiftData

enum SharedModelContainer {
    static let cloudKitContainerID = "iCloud.JonasMelo.aula-senac"

    static func make() -> ModelContainer {
        let schema = Schema([TodoList.self, TodoItem.self])
        let config = ModelConfiguration(
            schema: schema,
            cloudKitDatabase: .private(cloudKitContainerID)
        )
        do {
            return try ModelContainer(for: schema, configurations: config)
        } catch {
            fatalError("Erro ao criar ModelContainer: \(error)")
        }
    }
}
