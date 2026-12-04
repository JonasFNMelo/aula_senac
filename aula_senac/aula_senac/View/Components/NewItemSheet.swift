//
//  NewItemSheet.swift
//  aula_senac
//
//  Created by Francisco Losada on 02/12/26.
//

import SwiftUI

struct NewItemSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = NewItemSheetViewModel()
    @FocusState private var isTitleFocused: Bool

    let onCreate: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Novo Lembrete")
                .font(.headline)

            TextField("Nome do lembrete", text: $viewModel.title)
                .textFieldStyle(.roundedBorder)
                .focused($isTitleFocused)
                .onSubmit {
                    viewModel.submit(onCreate: onCreate, dismiss: dismiss)
                }

            HStack {
                Spacer()

                Button("Cancelar", role: .cancel) {
                    dismiss()
                }
                .keyboardShortcut(.cancelAction)

                Button("Adicionar") {
                    viewModel.submit(onCreate: onCreate, dismiss: dismiss)
                }
                .buttonStyle(.borderedProminent)
                .disabled(!viewModel.canCreate)
                .keyboardShortcut(.defaultAction)
            }
        }
        .padding(20)
        .frame(minWidth: 300)
        .frame(minWidth: 300)
        #if os(iOS)
        .presentationDetents([.height(170)])
        #endif
        .onAppear {
            isTitleFocused = true
        }
    }
}

#Preview {
    NewItemSheet { _ in }
}
