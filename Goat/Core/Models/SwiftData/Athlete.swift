//
//  Athlete.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

@Model
class Athlete {
    var athleteid: UUID
    var athletePhoto: Data?
    var athleteName: String
    var birthDate: Date
    var shirtNumber: Int
    var athletePosition: Positions
    var division: Division
    var team: Team?

    init(
        athletePhoto: Data? = nil,
        athleteName: String,
        birthDate: Date,
        shirtNumber: Int,
        athletePosition: Positions,
        division: Division,
        team: Team? = nil
    ) {
        self.athleteid = UUID()
        self.athletePhoto = athletePhoto
        self.athleteName = athleteName
        self.birthDate = birthDate
        self.shirtNumber = shirtNumber
        self.athletePosition = athletePosition
        self.division = division
        self.team = team
    }
}
