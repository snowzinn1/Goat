//
//  AthleteViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//

import SwiftUI
import SwiftData

/// ViewModel observável responsável pelos filtros de time e divisão e pelos critérios de ordenação da tela de atletas.
///
/// Controla a equipe selecionada (``selectedTeamID``), a divisão ativa (``selectedDivision``) e as opções
/// de classificação estatística e alfabética consumidas por `AthleteView` e ``TableAthleteViewModel``.
///
/// ### Exemplo de uso
/// ```swift
/// @State private var viewModel = AthleteViewModel()
///
/// viewModel.selectTeam(meuTime)
/// viewModel.sortMetrics = .assists
/// viewModel.sortOrder = .descending
/// ```
///
/// ## Topics
///
/// ### Inicialização
/// - ``init(selectedTeam:)``
///
/// ### Estado de Filtro e Ordenação
/// - ``selectedTeamID``
/// - ``selectedDivision``
/// - ``sortMetrics``
/// - ``sortNameAthlete``
/// - ``sortOrder``
/// - ``selectTeam(_:)``
///
/// ### Tipos de Ordenação
/// - ``SortMetrics``
/// - ``SortNameAthlete``
/// - ``SortOrder``
@Observable
final class AthleteViewModel {
    
    
    /// Categoria usada para filtrar os atletas (nil = todas)
    var selectedCategory: CategoryName? = nil
    
    /// Métricas estatísticas disponíveis para ordenação da tabela de atletas.
    enum SortMetrics: String, CaseIterable, Identifiable {
        /// Pontos marcados por partida.
        case points = "Pontos"
        /// Rebotes conquistados por partida.
        case rebounds = "Rebotes"
        /// Assistências realizadas por partida.
        case assists = "Assistências"
        /// Tocos (bloqueios) registrados por partida.
        case block = "Toco"
        /// Roubos de bola realizados por partida.
        case steal = "Roubos de Bola"
        /// Erros (*turnovers*) cometidos por partida.
        case turnovers = "Erros"

        /// Identificador único da métrica para conformidade com `Identifiable`.
        var id: Self { self }

        /// Valor correspondente da enumeração de domínio ``Skills``.
        var skill: Skills {
            switch self {
            case .points: return .points
            case .rebounds: return .rebounds
            case .assists: return .assists
            case .block: return .block
            case .steal: return .steal
            case .turnovers: return .turnovers
            }
        }
    }

    /// Critérios de desempate e ordenação alfabética pelo nome do atleta.
    enum SortNameAthlete: String, CaseIterable, Identifiable {
        /// Ordem alfabética crescente (`A` até `Z`).
        case az = "De A a Z"
        /// Ordem alfabética decrescente (`Z` até `A`).
        case za = "De Z a A"

        /// Identificador único da opção para conformidade com `Identifiable`.
        var id: Self { self }
    }

    /// Direção numérica de ordenação para a métrica selecionada.
    enum SortOrder: String, CaseIterable, Identifiable {
        /// Do menor para o maior valor estatístico.
        case ascending = "Crescente"
        /// Do maior para o menor valor estatístico.
        case descending = "Decrescente"

        /// Identificador único da direção para conformidade com `Identifiable`.
        var id: Self { self }
    }

    /// Guarda apenas o identificador para não reter um time excluído em outra aba.
    private(set) var selectedTeamID: PersistentIdentifier?

    /// Resolve a seleção usando a consulta atual, sem acessar a instância anterior.
    func selectedTeam(in teams: [Team]) -> Team? {
        guard let selectedTeamID else { return nil }
        return teams.first { $0.persistentModelID == selectedTeamID }
    }

    /// Divisão selecionada dentro do time atual. Quando `nil`, exibe todas as divisões do time.
    var selectedDivision: Division?
    /// Métrica estatística ativa para ordenação. O padrão é ``SortMetrics/points``.
    var sortMetrics: SortMetrics = .points
    /// Ordem alfabética usada como critério secundário de desempate. O padrão é ``SortNameAthlete/az``.
    var sortNameAthlete: SortNameAthlete = .az
    /// Direção da ordenação numérica da métrica ativa. O padrão é ``SortOrder/descending``.
    var sortOrder: SortOrder = .descending

    /// Define o time ativo para visualização e redefine ``selectedDivision`` para `nil`.
    ///
    /// - Parameter team: Novo ``Team`` selecionado ou `nil` para limpar a seleção.
    func selectTeam(_ team: Team?) {
        selectedTeamID = team?.persistentModelID
        selectedDivision = nil
    }
    
    /// Cria uma instância do ViewModel opcionalmente pré-configurada com um time selecionado.
    ///
    /// - Parameter selectedTeam: Time inicial selecionado. O padrão é `nil`.
    init(selectedTeam: Team? = nil) {
        self.selectedTeamID = selectedTeam?.persistentModelID
    }
}
