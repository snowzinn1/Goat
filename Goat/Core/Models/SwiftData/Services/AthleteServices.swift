//
//  AthleteServices.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import SwiftUI
import Foundation

/// Serviço responsável pelas operações de criação, atualização e remoção de entidades ``Athlete`` no SwiftData.
///
/// Centraliza regras de negócio associadas aos atletas, como validação de intervalo (`0...99`)
/// e unicidade do número de camisa dentro de uma mesma ``Division``, além da limpeza de registros
/// relacionados em ``AthleteMatches`` durante a exclusão.
///
/// ### Exemplo de uso
/// ```swift
/// let service = AthleteServices()
/// service.createAthlete(
///     athleteName: "Lucas Silva",
///     birthDate: Date(),
///     shirtNumber: 10,
///     athletePosition: .pointGuard,
///     division: sub18,
///     context: modelContext
/// )
/// ```
///
/// ## Topics
///
/// ### Criação
/// - ``createAthlete(athletePhoto:athleteName:birthDate:shirtNumber:athletePosition:division:context:)``
///
/// ### Atualização
/// - ``updateAthleteShirtNumber(of:newNumber:)``
/// - ``updatePosition(of:newPosition:)``
/// - ``updateAthleteName(of:newName:)``
/// - ``changeDivision(of:to:)``
///
/// ### Exclusão
/// - ``deleteAthlete(of:context:)``
struct AthleteServices {

    // MARK: - Create

    /// Cria uma nova instância de ``Athlete`` e a insere no contexto do SwiftData.
    ///
    /// A criação usa o número de camisa recebido sem verificar se já está em uso.
    /// A validação de intervalo e disponibilidade ocorre em ``updateAthleteShirtNumber(of:newNumber:)``.
    ///
    /// - Parameters:
    ///   - athletePhoto: Dados binários opcionais da foto do atleta. O padrão é `nil`.
    ///   - athleteName: Nome completo do atleta.
    ///   - birthDate: Data de nascimento do atleta.
    ///   - shirtNumber: Número da camisa atribuído ao atleta.
    ///   - athletePosition: Posição em quadra do atleta.
    ///   - division: Divisão à qual o atleta será vinculado.
    ///   - context: Contexto do SwiftData onde o registro será persistido.
    func createAthlete(
        athletePhoto: Data? = nil,
        athleteName: String,
        birthDate: Date,
        shirtNumber: Int,
        athletePosition: Positions,
        division: Division,
        context: ModelContext
    ) {
        let newAthlete = Athlete(
            athletePhoto: athletePhoto,
            athleteName: athleteName,
            birthDate: birthDate,
            shirtNumber: shirtNumber,
            athletePosition: athletePosition,
            division: division
        )

        context.insert(newAthlete)
    }

    // MARK: - Update

    /// Atualiza o número da camisa de um atleta após validar disponibilidade na divisão e intervalo permitido.
    ///
    /// A alteração só é aplicada caso `newNumber` esteja entre `0` e `99` e nenhum outro atleta
    /// da mesma ``Division`` utilize esse número.
    ///
    /// - Parameters:
    ///   - athlete: Atleta cujo número de camisa será alterado.
    ///   - newNumber: Novo número desejado (`0...99`).
    func updateAthleteShirtNumber(
        of athlete: Athlete,
        newNumber: Int
    ) {
        let isNumberTaken = athlete.division.athlete?.contains {
            $0.shirtNumber == newNumber &&
            $0.athleteid != athlete.athleteid
        } ?? false

        guard !isNumberTaken else {
            print("Esse número já pertence a algum jogador")
            return
        }

        guard (0...99).contains(newNumber) else {
            print("Número inválido")
            return
        }

        athlete.shirtNumber = newNumber
    }

    /// Atualiza a posição em quadra de um atleta.
    ///
    /// - Parameters:
    ///   - athlete: Atleta que terá a posição modificada.
    ///   - newPosition: Nova posição (``Positions``) atribuída ao atleta.
    func updatePosition(
        of athlete: Athlete,
        newPosition: Positions
    ) {
        athlete.athletePosition = newPosition
    }

    /// Atualiza o nome de um atleta existente.
    ///
    /// - Parameters:
    ///   - athlete: Atleta cujo nome será modificado.
    ///   - newName: Novo nome a ser atribuído.
    func updateAthleteName(
        of athlete: Athlete,
        newName: String
    ) {
        athlete.athleteName = newName
    }

    /// Transfere um atleta para uma nova divisão.
    ///
    /// - Parameters:
    ///   - athlete: Atleta que terá a divisão alterada.
    ///   - division: Nova ``Division`` de destino do atleta.
    func changeDivision(
        of athlete: Athlete,
        to division: Division
    ) {
        athlete.division = division
    }

    // MARK: - Delete

    /// Remove um atleta e todos os seus vínculos de estatísticas em ``AthleteMatches`` do contexto do SwiftData.
    ///
    /// - Parameters:
    ///   - athlete: Atleta a ser removido.
    ///   - context: Contexto do SwiftData onde a exclusão será executada.
    func deleteAthlete(
        of athlete: Athlete,
        context: ModelContext
    ) {
        let targetID = athlete.athleteid

        if let relatedRecords = try? context.fetch(FetchDescriptor<AthleteMatches>()) {
            for record in relatedRecords where record.athlete.athleteid == targetID {
                context.delete(record)
            }
        }

        athlete.team?.athletes.removeAll { $0.athleteid == targetID }
        athlete.division.athlete?.removeAll { $0.athleteid == targetID }
        context.delete(athlete)
        try? context.save()
    }
}
