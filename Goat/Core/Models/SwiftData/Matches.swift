//
//  Matches.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

/// Modelo persistente do SwiftData que representa uma partida esportiva de uma equipe.
///
/// Armazena o time principal (``Team``), o nome do adversário, o campeonato, a data,
/// a divisão participante (``Division``) e o status atual do confronto (``Status``).
@Model
class Matches{
    /// Identificador único da partida.
    var id: UUID
    /// Time da partida, ou `nil` se a equipe foi excluída.
    var team: Team?

    /// Bases antigas podem reter uma referência a um time já excluído.
    /// Consulte apenas a identidade persistente antes de ler os dados da equipe.
    func existingTeam(in teams: [Team]) -> Team? {
        guard let id = team?.persistentModelID else { return nil }
        return teams.first { $0.persistentModelID == id }
    }

    /// Nome do time atual ou indicação de que a partida perdeu o vínculo.
    func teamDisplayName(in teams: [Team]) -> String {
        existingTeam(in: teams)?.teamName ?? "Time excluído"
    }

    /// Nome da equipe adversária.
    var opponentTeam: String
    /// Nome do campeonato ou torneio em disputa.
    var championship: String
    /// Data e horário da partida.
    var date: Date
    /// Divisão responsável por disputar a partida.
    var division: Division
    /// Situação atual da partida (``Status/future`` ou ``Status/closed``).
    var status: Status
    
    /// Cria uma nova instância persistente de ``Matches``.
    ///
    /// - Parameters:
    ///   - team: Equipe principal da partida.
    ///   - opponentTeam: Nome da equipe adversária.
    ///   - championship: Nome do campeonato ou torneio.
    ///   - date: Data e horário agendados.
    ///   - division: Divisão participante.
    ///   - status: Situação inicial da partida (``Status``).
    init(team: Team, opponentTeam: String, championship: String, date: Date, division: Division,status: Status) {
        self.id = UUID()
        self.team = team
        self.opponentTeam = opponentTeam
        self.championship = championship
        self.date = date
        self.division = division
        self.status = status
    }
}
