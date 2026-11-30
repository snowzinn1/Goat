//
//  Team.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

@Model
class Team{
    var id: UUID
    var teamPhoto: Data?
    var teamName: String
    var teamDivision: [Division]
    
    init(teamPhoto: Data? = nil, teamName: String, teamDivision: [Division]) {
        self.id = UUID()
        self.teamPhoto = teamPhoto
        self.teamName = teamName
        self.teamDivision = teamDivision
    }
    
}
