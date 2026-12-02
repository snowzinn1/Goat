//
//  AthleteWorkouts.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation
import SwiftData

@Model
class AthleteWorkout {
    var id: UUID
    var athlete: Athlete
    var workout: Workouts
    var skills: [Skills: Double]
    var isActive: Bool
    
    init(
        athlete: Athlete,
        workout: Workouts,
        skills: [Skills: Double] = [.assists: 0, .block:0, .points: 0],
        isActive: Bool = true
    ) {
        self.id = UUID()
        self.athlete = athlete
        self.workout = workout
        self.skills = skills
        self.isActive = isActive
    }
}
