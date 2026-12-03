//
//  ToDoItem.swift
//  aula_senac
//
//  Created by Francisco Losada on 30/11/26.
//

import Foundation
import SwiftData

@Model
final class TodoItem {
    var id: UUID = UUID()
    var title: String = ""
    var isCompleted: Bool = false
    var createdAt: Date = Date.now
    var list: TodoList?

    init(id: UUID = UUID(),
         title: String,
         isCompleted: Bool = false,
         createdAt: Date = .now,
         list: TodoList? = nil
    ) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.createdAt = createdAt
        self.list = list
    }
}
