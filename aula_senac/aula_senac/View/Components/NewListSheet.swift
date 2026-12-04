//
//  NewListSheet.swift
//  aula_senac
//
//  Created by Francisco Losada on 02/12/26.
//

import SwiftUI

struct NewListSheet: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel = NewListSheetViewModel()
    
    let onCreate: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Nova Lista")
                .font(.headline)

            TextField("Nome da lista", text: $viewModel.title)
                .textFieldStyle(.roundedBorder)
                .onSubmit {
                    viewModel.submit(onCreate: onCreate, dismiss: dismiss)
                }

            HStack {
                Spacer()

                Button("Cancelar", role: .cancel) {
                    dismiss()
                }
                .keyboardShortcut(.cancelAction)

                Button("Criar") {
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
    }
}

#Preview {
    NewListSheet { _ in }
}
