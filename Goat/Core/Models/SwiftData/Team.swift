//
//  Team.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

@Model
class Team {
    var id: UUID
    var teamPhoto: Data?
    var teamName: String
    var teamDivision: [Division]
    var dataCriacao: Date

    @Relationship(deleteRule: .nullify, inverse: \Athlete.team)
    var athletes: [Athlete] = []

    init(
        teamPhoto: Data? = nil,
        teamName: String,
        teamDivision: [Division]
    ) {
        self.id = UUID()
        self.teamPhoto = teamPhoto
        self.teamName = teamName
        self.teamDivision = teamDivision
        self.dataCriacao = Date()
    }
}
