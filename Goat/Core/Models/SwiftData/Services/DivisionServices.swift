//
//  DivisionServices.swift
//  Goat
//
//  Created by Andre on 29/11/26.
//

import SwiftData
import Foundation
struct DivisionServices{
    func addAthlete(athlete: Athlete, in context: ModelContext){
        context.insert(athlete)
    }
    func updateDivision(division: Division,to newDivision: Division){
        division.name = newDivision.name
    }
    func changeDivisionStatus(to division: Division, category: CategoryName){
        division.category = category
    }
    
    func changeWorkoutsStatus(to workouts: Workouts, status: Status){
        workouts.status = status
    }
}
