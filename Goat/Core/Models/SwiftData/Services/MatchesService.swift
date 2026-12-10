//
//  MatchesService.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation
import SwiftData

/// Serviço responsável pela criação, atualização e remoção de partidas (``Matches``) no SwiftData.
///
/// Gerencia os dados cadastrais de uma partida — como adversário, campeonato, data, equipe,
/// divisão e situação (``Status``) — além de remover em cascata os registros associados
/// de ``AthleteMatches`` ao excluir um confronto.
///
/// ### Exemplo de uso
/// ```swift
/// let service = MatchesService()
/// service.createMatch(
///     team: meuTime,
///     opponentTeam: "Raptors",
///     championship: "Copa Estadual",
///     date: Date(),
///     division: sub18,
///     status: .future,
///     in: modelContext
/// )
/// ```
///
/// ## Topics
///
/// ### Criação
/// - ``createMatch(team:opponentTeam:championship:date:division:status:in:)``
///
/// ### Atualização
/// - ``changeMatchStatus(to:status:)``
/// - ``updateOpponentName(in:to:)``
/// - ``updateChampionshipName(in:to:)``
/// - ``updateTeam(in:to:)``
/// - ``updateDate(in:to:)``
/// - ``updateDivision(in:to:)``
///
/// ### Exclusão
/// - ``deleteMatch(_:in:)``
struct MatchesService{
    /// Altera o status de andamento ou conclusão de uma partida.
    ///
    /// - Parameters:
    ///   - match: Partida que terá o status modificado.
    ///   - status: Novo ``Status`` (por exemplo, `.future` ou `.closed`).
    func changeMatchStatus(to match: Matches, status: Status){
        match.status = status
        
    }

    /// Atualiza o nome da equipe adversária de uma partida.
    ///
    /// - Parameters:
    ///   - match: Partida a ser atualizada.
    ///   - newName: Novo nome do time adversário.
    func updateOpponentName(in match:Matches, to newName: String){
        match.opponentTeam = newName
    }

    /// Atualiza o nome do campeonato ao qual a partida pertence.
    ///
    /// - Parameters:
    ///   - match: Partida a ser atualizada.
    ///   - newName: Novo nome do campeonato ou torneio.
    func updateChampionshipName(in match: Matches, to newName: String){
        match.championship = newName
    }

    /// Altera a equipe principal vinculada à partida.
    ///
    /// - Parameters:
    ///   - match: Partida a ser atualizada.
    ///   - newTeam: Nova instância de ``Team`` associada ao confronto.
    func updateTeam(in match: Matches, to newTeam: Team){
        match.team = newTeam
    }
    
    /// Atualiza a data e o horário agendados para a partida.
    ///
    /// - Parameters:
    ///   - match: Partida a ser atualizada.
    ///   - newDate: Nova data da partida.
    func updateDate(in match: Matches,to newDate: Date){
        match.date = newDate
    }
    
    /// Atualiza a divisão vinculada à partida.
    ///
    /// - Parameters:
    ///   - match: Partida a ser atualizada.
    ///   - newDivision: Nova instância de ``Division`` associada ao jogo.
    func updateDivision(in match: Matches, to newDivision: Division){
        match.division = newDivision
    }

    /// Cria uma nova instância de ``Matches`` e a insere no contexto do SwiftData.
    ///
    /// - Parameters:
    ///   - team: Equipe principal da partida.
    ///   - opponentTeam: Nome da equipe adversária.
    ///   - championship: Nome do campeonato ou torneio.
    ///   - date: Data e horário do confronto.
    ///   - division: Divisão que disputará a partida.
    ///   - status: Situação inicial da partida (``Status``).
    ///   - context: Contexto do SwiftData onde a partida será persistida.
    func createMatch(team:Team,opponentTeam:String,championship: String,date: Date, division: Division, status: Status, in context:ModelContext){
       let newMatch = Matches(team: team, opponentTeam: opponentTeam, championship: championship, date: date, division: division, status: status)
        context.insert(newMatch)
    }

    /// Remove uma partida e todos os seus vínculos de desempenho em ``AthleteMatches`` do contexto do SwiftData.
    ///
    /// - Parameters:
    ///   - match: Partida a ser excluída.
    ///   - context: Contexto do SwiftData onde a exclusão será realizada.
    func deleteMatch(_ match: Matches, in context: ModelContext) {
        if let relatedRecords = try? context.fetch(FetchDescriptor<AthleteMatches>()) {
            for record in relatedRecords where record.matches.id == match.id {
                context.delete(record)
            }
        }
        context.delete(match)
    }
}
