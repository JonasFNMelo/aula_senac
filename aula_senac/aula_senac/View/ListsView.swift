//
//  ListsView.swift
//  aula_senac
//
//  Created by Francisco Losada on 30/11/26.
//

import SwiftUI
import SwiftData

struct ListsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \TodoList.createdAt, order: .reverse) private var lists: [TodoList]
    @Query private var allItems: [TodoItem]

    @Bindable var viewModel: TodoListViewModel

    var body: some View {
        List(selection: $viewModel.selectedList) {
            ForEach(lists) { list in
                NavigationLink(value: list) {
                    HStack(spacing: 12) {
                        Image(systemName: "list.bullet.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.blue)

                        Text(list.title)
                            .lineLimit(1)

                        Spacer()

                        Text("\(viewModel.pendingCount(for: list, in: allItems))")
                            .foregroundStyle(.secondary)
                            .monospacedDigit()
                    }
                    .padding(.vertical, 2)
                    #if os(macOS)
                    .contextMenu {
                        Button("Excluir", role: .destructive) {
                            viewModel.deleteList(list)
                        }
                    }
                    #endif
                }
            }
            .onDelete { offsets in
                viewModel.deleteLists(at: offsets, from: lists)
            }
        }
        .navigationTitle("Minhas Listas")
        // Barra superior esquerda, no edit, botão de deletar
        #if os(macOS)
        .onDeleteCommand {
            if let list = viewModel.selectedList {
                viewModel.deleteList(list)
            }
        }
        #endif
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    viewModel.isShowingNewListSheet = true
                } label: {
                    Label("Nova Lista", systemImage: "plus")
                }
                .help("Nova lista")
            }
        }
        .sheet(isPresented: $viewModel.isShowingNewListSheet) {
            NewListSheet { title in
                viewModel.createAndSelectList(title: title)
            }
        }
        .onAppear {
            viewModel.attach(modelContext: modelContext)
        }
    }
}

#Preview {
    @Previewable @State var viewModel = TodoListViewModel()

    NavigationStack {
        ListsView(viewModel: viewModel)
    }
    .modelContainer(for: [TodoList.self, TodoItem.self], inMemory: true)
}
