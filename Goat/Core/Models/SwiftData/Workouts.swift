//
//  Workouts.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

/// Modelo persistente do SwiftData que representa uma sessão de treino agendada ou concluída.
///
/// Associa um treino a um ``Team``, uma ``Division``, uma data/horário e um ``Status``.
@Model
class Workouts{
    /// Identificador único do treino.
    var id: UUID
    /// Equipe responsável pelo treino.
    var team: Team
    /// Data e horário programados para o treino.
    var date: Date
    /// Divisão da equipe para a qual o treino é direcionado.
    var division: Division
    /// Situação do treino (``Status/future`` ou ``Status/closed``).
    var status: Status

    /// Cria uma nova instância persistente de ``Workouts``.
    ///
    /// - Parameters:
    ///   - team: Equipe do treino.
    ///   - date: Data e horário do treino.
    ///   - division: Divisão participante.
    ///   - status: Situação inicial do treino (``Status``).
    init(team: Team, date: Date, division: Division, status: Status) {
        self.id = UUID()
        self.team = team
        self.date = date
        self.division = division
        self.status = status
    }
}
