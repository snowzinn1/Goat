//
//  AthleteViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//

import SwiftUI

@Observable
final class AthleteViewModel {

    enum SortMetrics: String, CaseIterable, Identifiable {
        case points = "Pontos"
        case rebounds = "Rebotes"
        case assists = "Assistências"
        case block = "Toco"
        case steal = "Roubos de Bola"
        case turnovers = "Erros"

        var id: Self { self }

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

    enum SortNameAthlete: String, CaseIterable, Identifiable {
        case az = "De A a Z"
        case za = "De Z a A"

        var id: Self { self }
    }

    enum SortOrder: String, CaseIterable, Identifiable {
        case ascending = "Crescente"
        case descending = "Decrescente"

        var id: Self { self }
    }

    var selectedTeam: Team?
    var selectedDivision: Division?
    var sortMetrics: SortMetrics = .points
    var sortNameAthlete: SortNameAthlete = .az
    var sortOrder: SortOrder = .descending

    func selectTeam(_ team: Team?) {
        selectedTeam = team
        selectedDivision = nil
    }
    
    init(selectedTeam: Team? = nil) {
        self.selectedTeam = selectedTeam
    }
}
