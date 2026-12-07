//
//  AthleteWorkouts.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation
import SwiftData

/// Modelo associativo do SwiftData que registra as estatísticas individuais de um ``Athlete`` em uma partida (``Matches``).
///
/// Relaciona um atleta a um confronto específico e mantém um dicionário de fundamentos (``Skills``)
/// com os valores numéricos contabilizados durante o jogo.
@Model
class AthleteMatches {
    /// Identificador único do registro estatístico.
    var id: UUID
    /// Atleta ao qual as estatísticas pertencem.
    var athlete: Athlete
    /// Partida em que o desempenho foi registrado.
    var matches: Matches
    /// Mapa de fundamentos (``Skills``) e suas respectivas pontuações acumuladas na partida.
    var skills: [Skills: Double]
    /// Indica se o atleta esteve ativo/participante na partida.
    var isActive: Bool
    
    /// Cria um novo registro de desempenho individual de um atleta para uma partida.
    ///
    /// - Parameters:
    ///   - athlete: Instância de ``Athlete`` avaliada.
    ///   - matches: Instância de ``Matches`` disputada.
    ///   - skills: Dicionário inicial de fundamentos. Por padrão, inicializa todos os casos de ``Skills`` com `0`.
    ///   - isActive: Define se o atleta está ativo na partida. O padrão é `true`.
    init(
        athlete: Athlete,
        matches: Matches,
        skills: [Skills: Double] = [.assists: 0, .block:0, .points: 0, .rebounds: 0, .steal: 0, .turnovers: 0],
        isActive: Bool = true
    ) {
        self.id = UUID()
        self.athlete = athlete
        self.matches = matches
        self.skills = skills
        self.isActive = isActive
    }
}
