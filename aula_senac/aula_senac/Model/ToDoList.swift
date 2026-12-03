//
//  ToDoList.swift
//  aula_senac
//
//  Created by Francisco Losada on 30/11/26.
//

import Foundation
import SwiftData

@Model
final class TodoList {
    var id: UUID = UUID()
    var title: String = ""
    var createdAt: Date = Date.now

    @Relationship(deleteRule: .cascade, inverse: \TodoItem.list)
    var items: [TodoItem]? = []   // ← opcional agora

    init(id: UUID = UUID(),
         title: String,
         createdAt: Date = .now,
         items: [TodoItem] = []
    ) {
        self.id = id
        self.title = title
        self.createdAt = createdAt
        self.items = items
    }
}
