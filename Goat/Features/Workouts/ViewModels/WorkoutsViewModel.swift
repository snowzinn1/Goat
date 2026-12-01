//
//  WorkoutsViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 30/11/26.
//

import SwiftUI

@Observable
final class WorkoutsViewModel {

    enum SortOrder: String, CaseIterable, Identifiable {
        case noOrder = "Nenhum"
        case newest = "Mais recente"
        case oldest = "Mais antiga"

        var id: Self { self }
    }

    var selectedStatus: Status = .future
    var sortOrder: SortOrder = .noOrder

    private let service: WorkoutsService

    init(service: WorkoutsService = WorkoutsService()) {
        self.service = service
    }

    // Lista

    func filteredWorkouts(from workouts: [Workouts]) -> [Workouts] {
        let filtered = workouts.filter { $0.status == selectedStatus }

        switch sortOrder {
        case .newest:
            return filtered.sorted { $0.date > $1.date }
        case .oldest:
            return filtered.sorted { $0.date < $1.date }
        case .noOrder:
            return selectedStatus == .future
                ? filtered.sorted { $0.date < $1.date }
                : filtered.sorted { $0.date > $1.date }
        }
    }

    var emptyTitle: String {
        switch selectedStatus {
        case .future: "Nenhum treino futuro"
        case .closed: "Nenhum treino encerrado"
        }
    }

    // Ações

    func finish(_ workouts: Workouts) {
        service.changeWorkoutsStatus(to: workouts, status: .closed)
    }

    func reactivate(_ workouts: Workouts) {
        service.changeWorkoutsStatus(to: workouts, status: .future)
    }
}
