//
//  Athlete.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

/// Modelo persistente do SwiftData que representa um atleta cadastrado no aplicativo.
///
/// Armazena informações pessoais, número de camisa, posição em quadra (``Positions``)
/// e os relacionamentos com sua ``Division`` obrigatória e seu ``Team`` opcional.
@Model
class Athlete {
    /// Identificador único do atleta.
    var athleteid: UUID
    /// Dados binários opcionais da foto de perfil do atleta.
    var athletePhoto: Data?
    /// Nome completo do atleta.
    var athleteName: String
    /// Data de nascimento do atleta.
    var birthDate: Date
    /// Número da camisa utilizada pelo atleta (`0` a `99`).
    var shirtNumber: Int
    /// Posição principal em que o atleta atua na quadra.
    var athletePosition: Positions
    /// Divisão etária/categoria à qual o atleta pertence.
    var division: Division
    /// Time ao qual o atleta está vinculado, caso aplicável.
    var team: Team?

    /// Cria uma nova instância persistente de ``Athlete``.
    ///
    /// - Parameters:
    ///   - athletePhoto: Dados binários opcionais da imagem do atleta. O padrão é `nil`.
    ///   - athleteName: Nome do atleta.
    ///   - birthDate: Data de nascimento do atleta.
    ///   - shirtNumber: Número da camisa do atleta.
    ///   - athletePosition: Posição em quadra (``Positions``).
    ///   - division: Divisão (``Division``) do atleta.
    ///   - team: Time (``Team``) associado ao atleta. O padrão é `nil`.
    init(
        athletePhoto: Data? = nil,
        athleteName: String,
        birthDate: Date,
        shirtNumber: Int,
        athletePosition: Positions,
        division: Division,
        team: Team? = nil
    ) {
        self.athleteid = UUID()
        self.athletePhoto = athletePhoto
        self.athleteName = athleteName
        self.birthDate = birthDate
        self.shirtNumber = shirtNumber
        self.athletePosition = athletePosition
        self.division = division
        self.team = team
    }
}
