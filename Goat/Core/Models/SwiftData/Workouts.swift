//
//  Workouts.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

@Model
class Workouts{
    var id: UUID
    var team: Team
    var date: Date
    var division: Division
    var status: Status

    init(team: Team, date: Date, division: Division, status: Status) {
        self.id = UUID()
        self.team = team
        self.date = date
        self.division = division
        self.status = status
    }
}
