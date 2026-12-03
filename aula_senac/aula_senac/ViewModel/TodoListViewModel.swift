//
//  TodoListViewModel.swift
//  aula_senac
//
//  Created by Francisco Losada on 30/11/26.
//

import Foundation
import Observation
import SwiftData

/// Manages todo lists, selection state, and list-level actions using SwiftData.
@Observable
final class TodoListViewModel {
    private var modelContext: ModelContext?

    var selectedList: TodoList?
    var isShowingNewListSheet = false

    var hasSelectedList: Bool {
        selectedList != nil
    }

    init(modelContext: ModelContext? = nil) {
        self.modelContext = modelContext
    }

    func attach(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func pendingCount(for list: TodoList) -> Int {
        list.items?.filter { !$0.isCompleted }.count ?? 0
    }

    /// Conta os pendentes a partir de um @Query de itens, que atualiza
    /// sozinho quando chegam mudanças do iCloud.
    func pendingCount(for list: TodoList, in items: [TodoItem]) -> Int {
        items.filter { $0.list?.id == list.id && !$0.isCompleted }.count
    }

    @discardableResult
    func addList(title: String) -> TodoList? {
        guard let context = modelContext else { return nil }
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty else { return nil }

        let newList = TodoList(title: trimmedTitle)
        context.insert(newList)
        save()
        return newList
    }

    func createAndSelectList(title: String) {
        if let createdList = addList(title: title) {
            selectedList = createdList
        }
    }

    func deleteList(_ list: TodoList) {
        if selectedList?.id == list.id {
            selectedList = nil
        }
        modelContext?.delete(list)
        save()
    }

    func deleteSelectedList() {
        guard let selectedList else { return }
        deleteList(selectedList)
    }

    func deleteLists(at offsets: IndexSet, from lists: [TodoList]) {
        guard let context = modelContext else { return }
        for index in offsets {
            guard lists.indices.contains(index) else { continue }
            let list = lists[index]
            if selectedList?.id == list.id {
                selectedList = nil
            }
            context.delete(list)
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
