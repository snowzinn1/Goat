//
//  WorkoutsService.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation

/// Serviço responsável pela atualização de status e atributos de sessões de treino (``Workouts``).
///
/// ### Exemplo de uso
/// ```swift
/// let service = WorkoutsService()
/// service.changeWorkoutsStatus(to: treino, status: .closed)
/// ```
///
/// ## Topics
///
/// ### Atualização
/// - ``changeWorkoutsStatus(to:status:)``
/// - ``updateTeam(in:new:)``
/// - ``updateDate(in:new:)``
/// - ``updateDivision(in:new:)``
struct WorkoutsService{
    /// Altera a situação atual de um treino (por exemplo, encerrar ou reativar).
    ///
    /// - Parameters:
    ///   - workouts: Instância de ``Workouts`` que terá o status modificado.
    ///   - status: Novo ``Status`` a ser atribuído.
    func changeWorkoutsStatus(to workouts: Workouts, status: Status){
        workouts.status = status
    }

    /// Atualiza a equipe vinculada a uma sessão de treino.
    ///
    /// - Parameters:
    ///   - workout: Treino a ser atualizado.
    ///   - newTeam: Nova instância de ``Team`` associada ao treino.
    func updateTeam(in workout: Workouts, new newTeam: Team){
        workout.team = newTeam
    }

    /// Atualiza a data e o horário programados para um treino.
    ///
    /// - Parameters:
    ///   - workout: Treino a ser atualizado.
    ///   - newDate: Nova data e horário do treino.
    func updateDate(in workout: Workouts, new newDate: Date){
        workout.date = newDate
    }

    /// Atualiza a divisão associada a uma sessão de treino.
    ///
    /// - Parameters:
    ///   - workout: Treino a ser atualizado.
    ///   - newDivision: Nova instância de ``Division`` vinculada ao treino.
    func updateDivision(in workout:Workouts, new newDivision: Division){
        workout.division = newDivision
    }
    
}
