//
//  MatchesService.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation
import SwiftData

struct MatchesService{
    func changeMatchStatus(to match: Matches, status: Status){
        match.status = status
        
    }
    func updateOpponentName(in match:Matches, to newName: String){
        match.opponentTeam = newName
    }
    func updateChampionshipName(in match: Matches, to newName: String){
        match.championship = newName
    }
    func updateTeam(in match: Matches, to newTeam: Team){
        match.team = newTeam
    }
    
    func updateDate(in match: Matches,to newDate: Date){
        match.date = newDate
    }
    
    func updateDivision(in match: Matches, to newDivision: Division){
        match.division = newDivision
    }
    func createMatch(team:Team,opponentTeam:String,championship: String,date: Date, division: Division, status: Status, in context:ModelContext){
       let newMatch = Matches(team: team, opponentTeam: opponentTeam, championship: championship, date: date, division: division, status: status)
        context.insert(newMatch)
    }

    func deleteMatch(_ match: Matches, in context: ModelContext) {
        if let relatedRecords = try? context.fetch(FetchDescriptor<AthleteMatches>()) {
            for record in relatedRecords where record.matches.id == match.id {
                context.delete(record)
            }
        }
        context.delete(match)
    }
}
