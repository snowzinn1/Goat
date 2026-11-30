//
//  MatchesService.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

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
}
