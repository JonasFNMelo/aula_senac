//
//  ContentView.swift
//  aula_senac_iPhone
//
//  Created by Jonas Fernando Nascimento Melo on 02/12/26.
//

import SwiftUI
import SwiftData

/// No iPhone a navegação é em pilha: Listas → Lembretes da lista.
struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    @State private var viewModel = TodoListViewModel()
    @State private var path: [TodoList] = []

    var body: some View {
        NavigationStack(path: $path) {
            ListsScreen(viewModel: viewModel) { newList in
                path.append(newList)
            }
            .navigationDestination(for: TodoList.self) { list in
                ListDetailScreen(list: list)
            }
        }
        .onAppear {
            viewModel.attach(modelContext: modelContext)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [TodoList.self, TodoItem.self], inMemory: true)
}
