//
//  WorkoutsService.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation

struct WorkoutsService{
    func changeWorkoutsStatus(to workouts: Workouts, status: Status){
        workouts.status = status
    }
    func updateTeam(in workout: Workouts, new newTeam: Team){
        workout.team = newTeam
    }
    func updateDate(in workout: Workouts, new newDate: Date){
        workout.date = newDate
    }
    func updateDivision(in workout:Workouts, new newDivision: Division){
        workout.division = newDivision
    }
    
}
