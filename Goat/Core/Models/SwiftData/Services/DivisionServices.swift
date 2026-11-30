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
    func updateDivisionName(division: Division,to newName: String){
        division.name = newName
    }

}
