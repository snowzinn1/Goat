//
//  TeamService.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation

struct TeamService{
    
    func updatePhoto(in team: Team, new newPhoto: Data){
        team.teamPhoto = newPhoto
    }
    func updateTeamName(in team: Team, new newTeamName: String){
        team.teamName = newTeamName
    }
    
    
}
