//
//  ListStatsInspector.swift
//  aula_senac
//
//  Created by Francisco Losada on 04/12/26.
//

import SwiftUI

struct ListStatsInspector: View {
    let items: [TodoItem]

    private var completedCount: Int {
        items.filter(\.isCompleted).count
    }

    var body: some View {
        Form {
            LabeledContent("Total", value: "\(items.count)")
            LabeledContent("Concluídos", value: "\(completedCount)")
            LabeledContent("Pendentes", value: "\(items.count - completedCount)")
        }
        .formStyle(.grouped)
        .inspectorColumnWidth(min: 180, ideal: 220, max: 300)
    }
}
