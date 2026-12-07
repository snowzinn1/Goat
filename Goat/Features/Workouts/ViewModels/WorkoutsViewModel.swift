//
//  WorkoutsViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 30/11/26.
//

import SwiftUI

/// ViewModel observável responsável pela filtragem, ordenação e atualização de status dos treinos em ``WorkoutsView``.
///
/// ### Exemplo de uso
/// ```swift
/// @State private var viewModel = WorkoutsViewModel()
/// viewModel.selectedStatus = .future
/// let lista = viewModel.filteredWorkouts(from: workouts)
/// ```
///
/// ## Topics
///
/// ### Inicialização
/// - ``init(service:)``
///
/// ### Filtro e Ordenação
/// - ``selectedStatus``
/// - ``sortOrder``
/// - ``SortOrder``
/// - ``emptyTitle``
/// - ``filteredWorkouts(from:)``
///
/// ### Ações
/// - ``finish(_:)``
/// - ``reactivate(_:)``
@Observable
final class WorkoutsViewModel {

    /// Critérios de ordenação por data disponíveis para a listagem de treinos.
    enum SortOrder: String, CaseIterable, Identifiable {
        /// Ordenação padrão conforme o status ativo (mais próximos primeiro para futuros; mais recentes para encerrados).
        case noOrder = "Nenhum"
        /// Da data mais recente/futura para a mais antiga.
        case newest = "Mais recente"
        /// Da data mais antiga para a mais recente/futura.
        case oldest = "Mais antiga"

        /// Identificador único da opção para conformidade com `Identifiable`.
        var id: Self { self }
    }

    /// Status atualmente selecionado no controle segmentado. O padrão é ``Status/future``.
    var selectedStatus: Status = .future
    /// Ordem de classificação selecionada para os treinos. O padrão é ``SortOrder/noOrder``.
    var sortOrder: SortOrder = .noOrder

    private let service: WorkoutsService

    /// Cria uma nova instância do ViewModel injetando o serviço de treinos.
    ///
    /// - Parameter service: Instância de ``WorkoutsService`` utilizada nas alterações de status.
    init(service: WorkoutsService = WorkoutsService()) {
        self.service = service
    }

    // MARK: - Lista

    /// Filtra a coleção de treinos por ``selectedStatus`` e ordena conforme ``sortOrder``.
    ///
    /// - Parameter workouts: Lista bruta de ``Workouts`` carregada do SwiftData.
    /// - Returns: Array de ``Workouts`` filtrado e ordenado para exibição.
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

    /// Título exibido no cartão de estado vazio de acordo com ``selectedStatus``.
    var emptyTitle: String {
        switch selectedStatus {
        case .future: "Nenhum treino futuro"
        case .closed: "Nenhum treino encerrado"
        }
    }

    // MARK: - Ações

    /// Marca uma sessão de treino como encerrada (``Status/closed``).
    ///
    /// - Parameter workouts: Treino a ser encerrado.
    func finish(_ workouts: Workouts) {
        service.changeWorkoutsStatus(to: workouts, status: .closed)
    }

    /// Reativa uma sessão de treino encerrada alterando seu status para ``Status/future``.
    ///
    /// - Parameter workouts: Treino a ser reativado.
    func reactivate(_ workouts: Workouts) {
        service.changeWorkoutsStatus(to: workouts, status: .future)
    }
}
