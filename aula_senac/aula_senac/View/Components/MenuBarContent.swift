//
//  MenuBarContent.swift
//  aula_senac
//
//  Created by Francisco Losada on 04/12/26.
//

#if os(macOS)
import SwiftUI
import SwiftData
import AppKit

struct MenuBarContent: View {
    @Query(filter: #Predicate<TodoItem> { !$0.isCompleted })
    private var pending: [TodoItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(pending.count) lembretes pendentes")
                .font(.headline)

            Divider()

            Button("Abrir Lembretes") {
                NSApp.activate()
            }
            Button("Sair") {
                NSApplication.shared.terminate(nil)
            }
        }
        .padding(12)
        .frame(width: 220)
    }
}
#endif
