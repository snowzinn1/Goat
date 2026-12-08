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
    func changeDivisionStatus(to division: Division, category: CategoryName){
        division.category = category
    }
    
    func changeWorkoutsStatus(to workouts: Workouts, status: Status){
        workouts.status = status
    }
}
