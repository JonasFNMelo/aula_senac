//
//  NewListSheetViewModel.swift
//  aula_senac
//
//  Created by Francisco Losada on 02/12/26.
//

import Observation
import SwiftUI

/// Manages input validation and submission for `NewListSheet`.
@Observable
final class NewListSheetViewModel {
    var title = ""

    var trimmedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var canCreate: Bool {
        !trimmedTitle.isEmpty
    }

    func submit(onCreate: (String) -> Void, dismiss: DismissAction) {
        guard canCreate else { return }
        onCreate(trimmedTitle)
        dismiss()
    }
}
