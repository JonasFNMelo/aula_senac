//
//  EmptyListView.swift
//  aula_senac
//
//  Created by Francisco Losada on 02/12/26.
//

import SwiftUI

struct EmptyListView: View {
    var body: some View {
        ContentUnavailableView(
            "Selecione uma lista",
            systemImage: "checklist",
            description: Text("Escolha uma lista ao lado ou toque em + para criar uma nova.")
        )
    }
}

#Preview {
    EmptyListView()
}
