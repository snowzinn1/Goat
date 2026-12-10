//
//  DivisionServices.swift
//  Goat
//
//  Created by Andre on 29/11/26.
//

import SwiftData
import Foundation

/// Serviço responsável por operações de gerenciamento de divisões (``Division``) e vinculação de atletas no SwiftData.
///
/// ### Exemplo de uso
/// ```swift
/// let service = DivisionServices()
/// service.addAthlete(athlete: novoAtleta, in: modelContext)
/// ```
///
/// ## Topics
///
/// ### Operações
/// - ``addAthlete(athlete:in:)``
/// - ``updateDivision(division:to:)``
/// - ``changeDivisionStatus(to:category:)``
/// - ``deleteDivision(_:from:in:)``
struct DivisionServices{
    /// Insere um atleta associado a uma divisão no contexto do SwiftData.
    ///
    /// - Parameters:
    ///   - athlete: Instância de ``Athlete`` a ser persistida.
    ///   - context: Contexto do SwiftData onde o atleta será inserido.
    func addAthlete(athlete: Athlete, in context: ModelContext){
        context.insert(athlete)
    }

    /// Atualiza o identificador de nome de uma divisão com base nos dados de outra instância de ``Division``.
    ///
    /// - Parameters:
    ///   - division: Divisão existente que terá o nome atualizado.
    ///   - newDivision: Divisão contendo o novo valor de `name` a ser aplicado.
    func updateDivision(division: Division,to newDivision: Division){
        division.name = newDivision.name
    }

    /// Altera a categoria (masculino ou feminino) de uma divisão existente.
    ///
    /// - Parameters:
    ///   - division: Divisão que terá a categoria modificada.
    ///   - category: Nova ``CategoryName`` atribuída à divisão.
    func changeDivisionStatus(to division: Division, category: CategoryName){
        division.category = category
    }

    /// Remove uma divisão de um time, limpa seus registros associados em ``AthleteMatches`` e salva imediatamente no SwiftData.
    ///
    /// - Parameters:
    ///   - division: Divisão a ser excluída.
    ///   - team: Time cujo array `teamDivision` será atualizado imediatamente.
    ///   - context: Contexto do SwiftData onde a exclusão será persistida.
    func deleteDivision(_ division: Division, from team: Team, in context: ModelContext) {
        team.teamDivision.removeAll { $0.id == division.id }

        if let relatedRecords = try? context.fetch(FetchDescriptor<AthleteMatches>()) {
            for record in relatedRecords where record.athlete.division.id == division.id || record.matches.division.id == division.id {
                context.delete(record)
            }
        }

        context.delete(division)
        try? context.save()
    }
    
}
