//
//  AthleteWorkouts.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation
import SwiftData

@Model
class AthleteMatches {
    var id: UUID
    var athlete: Athlete
    var matches: Matches
    var skills: [Skills: Double]
    var isActive: Bool
    
    init(
        athlete: Athlete,
        matches: Matches,
        skills: [Skills: Double] = [.assists: 0, .block:0, .points: 0, .rebounds: 0, .steal: 0, .turnovers: 0],
        isActive: Bool = true
    ) {
        self.id = UUID()
        self.athlete = athlete
        self.matches = matches
        self.skills = skills
        self.isActive = isActive
    }
}
