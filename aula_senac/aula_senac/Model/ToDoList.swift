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
    var id: UUID
    var title: String
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \TodoItem.list)
    var items: [TodoItem]

    init(
        id: UUID = UUID(),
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
