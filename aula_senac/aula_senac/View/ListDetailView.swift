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
    
    @State private var searchText = ""
    @State private var showInspector = false
    @AppStorage("showCompleted") private var showCompleted = true
    #if os(macOS)
    @State private var hoveredItemID: PersistentIdentifier?
    #endif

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
                .help("Clique para concluir ou reabrir")
                #if os(macOS)
                .padding(.vertical, 2)
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(hoveredItemID == item.persistentModelID ? Color.primary.opacity(0.06) : .clear)
                )
                .onHover { isHovering in
                    hoveredItemID = isHovering ? item.persistentModelID : nil
                }
                #endif
                .contextMenu {
                    Button(item.isCompleted ? "Reabrir" : "Concluir") {
                        viewModel.toggleCompletion(for: item)
                    }
                    Button("Excluir", role: .destructive) {
                        if let index = sortedItems.firstIndex(of: item) {
                            viewModel.deleteItems(at: IndexSet(integer: index), from: sortedItems)
                        }
                    }
                }
            }
            .onDelete { offsets in
                viewModel.deleteItems(at: offsets, from: sortedItems)
            }
        }
        .navigationTitle(viewModel.list.title)
        .searchable(text: $searchText, placement: .toolbar, prompt: "Buscar lembretes")
        .inspector(isPresented: $showInspector) {
            ListStatsInspector(items: items)
        }
        #if os(macOS)
        .navigationSubtitle("\(items.filter { !$0.isCompleted }.count) pendentes")
        #endif
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                ViewThatFits(in: .horizontal) {
                    Button {
                        viewModel.isShowingNewItemSheet = true
                    } label: {
                        Label("Novo Lembrete", systemImage: "plus")
                            .labelStyle(.titleAndIcon)
                    }
                }
            }
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showInspector.toggle()
                } label: {
                    Label("Inspetor", systemImage: "sidebar.trailing")
                }
                .help("Mostrar ou ocultar o inspetor")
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
