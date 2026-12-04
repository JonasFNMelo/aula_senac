//
//  SettingsView.swift
//  aula_senac
//
//  Created by Francisco Losada on 04/12/26.
//

#if os(macOS)
import SwiftUI
import CloudKit

struct SettingsView: View {
    var body: some View {
        TabView {
            GeneralSettingsView()
                .tabItem { Label("Geral", systemImage: "gearshape") }

            ICloudSettingsView()
                .tabItem { Label("iCloud", systemImage: "icloud") }
        }
        .frame(width: 450)
    }
}

private struct GeneralSettingsView: View {
    @AppStorage("showCompleted") private var showCompleted = true

    var body: some View {
        Form {
            Toggle("Mostrar lembretes concluídos", isOn: $showCompleted)
        }
        .formStyle(.grouped)
    }
}

private struct ICloudSettingsView: View {
    @State private var status: CKAccountStatus?

    var body: some View {
        Form {
            LabeledContent("Conta iCloud", value: statusText)
        }
        .formStyle(.grouped)
        .task {
            status = try? await CKContainer.default().accountStatus()
        }
    }

    private var statusText: String {
        switch status {
        case .available: "Disponível"
        case .noAccount: "Sem conta"
        case .restricted: "Restrita"
        case .couldNotDetermine: "Indeterminado"
        case .temporarilyUnavailable: "Temporariamente indisponível"
        case nil: "Verificando..."
        @unknown default: "Desconhecido"
        }
    }
}
#endif
