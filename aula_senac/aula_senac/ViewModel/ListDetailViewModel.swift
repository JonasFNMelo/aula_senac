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
        sorted(list.items ?? [])
    }

    /// Ordena itens vindos de um @Query: pendentes primeiro, mais novos no topo.
    func sorted(_ items: [TodoItem]) -> [TodoItem] {
        items.sorted { lhs, rhs in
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
        save()
    }

    func toggleCompletion(for item: TodoItem) {
        item.isCompleted.toggle()
        save()
    }

    func deleteItem(_ item: TodoItem) {
        modelContext?.delete(item)
        save()
    }

    func deleteItems(at offsets: IndexSet) {
        deleteItems(at: offsets, from: sortedItems)
    }

    func deleteItems(at offsets: IndexSet, from currentItems: [TodoItem]) {
        guard let context = modelContext else { return }
        for index in offsets {
            guard currentItems.indices.contains(index) else { continue }
            context.delete(currentItems[index])
        }
        save()
    }

    /// Salva na hora. O CloudKit só envia (export) o que já foi salvo,
    /// e o autosave do SwiftData pode demorar.
    private func save() {
        guard let modelContext, modelContext.hasChanges else { return }
        try? modelContext.save()
    }
}
