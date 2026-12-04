//
//  AppCommands.swift
//  aula_senac
//
//  Created by Francisco Losada on 04/12/26.
//

import Foundation
import SwiftUI

extension FocusedValues {
    @Entry var todoListViewModel: TodoListViewModel?
    @Entry var listDetailViewModel: ListDetailViewModel?
    @Entry var showInspector: Binding<Bool>?
}

struct AppCommands: Commands {
    @FocusedValue(\.todoListViewModel) private var listsViewModel
    @FocusedValue(\.listDetailViewModel) private var detailViewModel
    @FocusedBinding(\.showInspector) private var isInspectorShown

    var body: some Commands {
        CommandGroup(replacing: .newItem) {
            Button("Nova Lista") {
                listsViewModel?.isShowingNewListSheet = true
            }
            .keyboardShortcut("n", modifiers: .command)
            .disabled(listsViewModel == nil)

            Button("Novo Lembrete") {
                detailViewModel?.isShowingNewItemSheet = true
            }
            .keyboardShortcut("n", modifiers: [.command, .shift])
            .disabled(detailViewModel == nil)
        }

        CommandGroup(after: .toolbar) {
            Button((isInspectorShown ?? false) ? "Ocultar Inspetor" : "Mostrar Inspetor") {
                isInspectorShown?.toggle()
            }
            .keyboardShortcut("i", modifiers: [.command, .option])
            .disabled(isInspectorShown == nil)
        }
    }
}
