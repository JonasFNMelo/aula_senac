//
//  ListDetailScreen.swift
//  aula_senac_iPhone
//

import SwiftUI
import SwiftData

/// Lembretes de uma lista. Reaproveita a mesma ListDetailViewModel do Mac.
struct ListDetailScreen: View {
    @Environment(\.modelContext) private var modelContext

    @State private var viewModel: ListDetailViewModel
    /// @Query atualiza a tela quando chegam itens do iCloud;
    /// list.items sozinho não avisa a View.
    @Query private var items: [TodoItem]

    private var sortedItems: [TodoItem] { viewModel.sorted(items) }

    init(list: TodoList) {
        _viewModel = State(initialValue: ListDetailViewModel(list: list))
        let listID = list.id
        _items = Query(filter: #Predicate<TodoItem> { item in
            item.list?.id == listID
        })
    }

    private var completedCount: Int {
        sortedItems.filter(\.isCompleted).count
    }

    var body: some View {
        List {
            if !sortedItems.isEmpty {
                Section {
                    ForEach(sortedItems) { item in
                        ItemRow(item: item) {
                            withAnimation {
                                viewModel.toggleCompletion(for: item)
                            }
                        }
                    }
                    .onDelete { offsets in
                        viewModel.deleteItems(at: offsets, from: sortedItems)
                    }
                } header: {
                    Text("\(completedCount) de \(sortedItems.count) concluídos")
                }
            }
        }
        .overlay {
            if sortedItems.isEmpty {
                ContentUnavailableView(
                    "Nenhum lembrete",
                    systemImage: "checklist",
                    description: Text("Toque em Novo Lembrete para adicionar.")
                )
            }
        }
        .navigationTitle(viewModel.list.title)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .bottomBar) {
                Button {
                    viewModel.isShowingNewItemSheet = true
                } label: {
                    Label("Novo Lembrete", systemImage: "plus.circle.fill")
                        .labelStyle(.titleAndIcon)
                        .font(.headline)
                }
            }
        }
        .sheet(isPresented: $viewModel.isShowingNewItemSheet) {
            NewItemSheet { title in
                viewModel.addItem(title: title)
            }
        }
        .onAppear {
            viewModel.attach(modelContext: modelContext)
        }
    }
}

private struct ItemRow: View {
    let item: TodoItem
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 12) {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(item.isCompleted ? Color.blue : Color.secondary)

                Text(item.title)
                    .strikethrough(item.isCompleted)
                    .foregroundStyle(item.isCompleted ? Color.secondary : Color.primary)

                Spacer()
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(item.title)
        .accessibilityValue(item.isCompleted ? "Concluído" : "Pendente")
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: TodoList.self, TodoItem.self, configurations: config)

    let sampleList = TodoList(title: "Compras")
    container.mainContext.insert(sampleList)
    container.mainContext.insert(TodoItem(title: "Leite", list: sampleList))
    container.mainContext.insert(TodoItem(title: "Café", isCompleted: true, list: sampleList))

    return NavigationStack {
        ListDetailScreen(list: sampleList)
    }
    .modelContainer(container)
}
