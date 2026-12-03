//
//  ListDetailViewModel.swift
//  aula_senac
//
//  Created by Francisco Losada on 02/12/26.
//

import Foundation
import Observation
import SwiftData

/// Manages items, sorting, and draft input for a specific `TodoList`.
@Observable
final class ListDetailViewModel {
    private var modelContext: ModelContext?

    let list: TodoList
    var isShowingNewItemSheet = false

    var sortedItems: [TodoItem] {
        list.items.sorted { lhs, rhs in
            if lhs.isCompleted != rhs.isCompleted {
                return !lhs.isCompleted
            }
            return lhs.createdAt > rhs.createdAt
        }
    }

    init(list: TodoList, modelContext: ModelContext? = nil) {
        self.list = list
        self.modelContext = modelContext
    }

    func attach(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func addItem(title: String) {
        guard let context = modelContext else { return }
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty else { return }

        let newItem = TodoItem(title: trimmedTitle, list: list)
        context.insert(newItem)
    }

    func toggleCompletion(for item: TodoItem) {
        item.isCompleted.toggle()
    }

    func deleteItem(_ item: TodoItem) {
        modelContext?.delete(item)
    }

    func deleteItems(at offsets: IndexSet) {
        guard let context = modelContext else { return }
        let currentItems = sortedItems
        for index in offsets {
            guard currentItems.indices.contains(index) else { continue }
            context.delete(currentItems[index])
        }
    }
}
