//
//  DivisionViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//
import SwiftUI

@Observable
final class DivisionViewModel {

    var selectedStatus: CategoryName = .male

    private let service: DivisionServices

    init(service: DivisionServices = DivisionServices()) {
        self.service = service
    }

    var emptyTitle: String {
        switch selectedStatus {
        case .male: "Nenhuma divisão masculina"
        case .female: "Nenhuma divisão feminina"
        }
    }

    // Ações

    func female(_ division: Division) {
        service.changeDivisionStatus(to: division, category: .female)
    }

    func male(_ division: Division) {
        service.changeDivisionStatus(to: division, category: .male)
    }
}
