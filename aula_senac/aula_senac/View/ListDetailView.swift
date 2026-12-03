//
//  ListDetailView.swift
//  aula_senac
//
//  Created by Francisco Losada on 30/11/26.
//

import SwiftUI
import SwiftData

struct ListDetailView: View {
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
    
    var body: some View {
        List {
            ForEach(sortedItems) { item in
                HStack(spacing: 12) {
                    Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                        .font(.title3)
                        .foregroundStyle(item.isCompleted ? .blue : .secondary)
                    
                    Text(item.title)
                        .strikethrough(item.isCompleted)
                        .foregroundStyle(item.isCompleted ? .secondary : .primary)
                    
                    Spacer()
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    viewModel.toggleCompletion(for: item)
                }
            }
            .onDelete { offsets in
                viewModel.deleteItems(at: offsets, from: sortedItems)
            }
        }
        .navigationTitle(viewModel.list.title)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                ViewThatFits(in: .horizontal) {
                    Button {
                        viewModel.isShowingNewItemSheet = true
                    } label: {
                        Label("Novo Lembrete", systemImage: "plus")
                            .labelStyle(.titleAndIcon)
                    }
                    
                    Button {
                        viewModel.isShowingNewItemSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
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

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: TodoList.self, TodoItem.self, configurations: config)
    
    let sampleList = TodoList(title: "Compras")
    let item1 = TodoItem(title: "Leite", isCompleted: false, list: sampleList)
    let item2 = TodoItem(title: "Café", isCompleted: true, list: sampleList)
    
    container.mainContext.insert(sampleList)
    container.mainContext.insert(item1)
    container.mainContext.insert(item2)
    
    return NavigationStack {
        ListDetailView(list: sampleList)
    }
    .modelContainer(container)
}
