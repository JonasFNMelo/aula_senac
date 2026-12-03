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
        NavigationSplitView {
            ListsView(viewModel: viewModel)
                .navigationSplitViewColumnWidth(min: 220, ideal: 260)
        } detail: {
            if let selectedList = viewModel.selectedList {
                ListDetailView(list: selectedList)
                    .id(selectedList.id)
            } else {
                EmptyListView()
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
