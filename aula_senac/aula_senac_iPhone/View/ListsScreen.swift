//
//  ListsScreen.swift
//  aula_senac_iPhone
//

import SwiftUI
import SwiftData

/// Tela inicial do iPhone: todas as listas, com a contagem de pendentes.
struct ListsScreen: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \TodoList.createdAt, order: .reverse) private var lists: [TodoList]
    @Query private var allItems: [TodoItem]

    @Bindable var viewModel: TodoListViewModel
    /// Chamado depois de criar uma lista, para abrir a lista nova.
    var onCreate: (TodoList) -> Void = { _ in }

    var body: some View {
        List {
            ForEach(lists) { list in
                NavigationLink(value: list) {
                    ListRow(title: list.title, pendingCount: viewModel.pendingCount(for: list, in: allItems))
                }
            }
            .onDelete { offsets in
                viewModel.deleteLists(at: offsets, from: lists)
            }
        }
        .overlay {
            if lists.isEmpty {
                ContentUnavailableView(
                    "Nenhuma lista",
                    systemImage: "list.bullet",
                    description: Text("Toque em + para criar sua primeira lista. Listas criadas no Mac aparecem aqui também.")
                )
            }
        }
        .navigationTitle("Minhas Listas")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    viewModel.isShowingNewListSheet = true
                } label: {
                    Label("Nova Lista", systemImage: "plus")
                }
            }
        }
        .sheet(isPresented: $viewModel.isShowingNewListSheet) {
            NewListSheet { title in
                if let newList = viewModel.addList(title: title) {
                    onCreate(newList)
                }
            }
        }
        .onAppear {
            viewModel.attach(modelContext: modelContext)
        }
    }
}

private struct ListRow: View {
    let title: String
    let pendingCount: Int

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "list.bullet.circle.fill")
                .font(.title)
                .foregroundStyle(.blue)

            Text(title)
                .lineLimit(1)

            Spacer()

            Text("\(pendingCount)")
                .foregroundStyle(.secondary)
                .monospacedDigit()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    @Previewable @State var viewModel = TodoListViewModel()

    NavigationStack {
        ListsScreen(viewModel: viewModel)
    }
    .modelContainer(for: [TodoList.self, TodoItem.self], inMemory: true)
}
