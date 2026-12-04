//
//  ContentView.swift
//  aula_senac
//
//  Created by Francisco Losada on 30/11/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    @State private var viewModel = TodoListViewModel()
    @State private var columnVisibility: NavigationSplitViewVisibility = .automatic

    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            ListsView(viewModel: viewModel)
                .navigationSplitViewColumnWidth(min: 220, ideal: 260, max: 320)
        } detail: {
            if let selectedList = viewModel.selectedList {
                ListDetailView(list: selectedList)
                    .id(selectedList.id)
            } else {
                ContentUnavailableView("Selecione uma lista", systemImage: "list.bullet")
            }
        }
        #if os(macOS)
        .frame(minWidth: 400, minHeight: 450)
        #endif
        .onAppear {
            viewModel.attach(modelContext: modelContext)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [TodoList.self, TodoItem.self], inMemory: true)
}
