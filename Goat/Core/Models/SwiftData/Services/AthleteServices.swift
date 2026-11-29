//
//  AthleteServices.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData

struct AthleteServices{
    
    func updateAthleteShirtNumber(athlete:Athlete,newNumber: Int){
        guard newNumber >= 0 else {
            print("Número da camisa não pode ser menor que 0")
            return
        }
        guard newNumber <= 99 else{
            print("Número da camisa não pode ser maior que 99")
            return
        }
        athlete.shirtNumber = newNumber
    }
    
    func deleteAthlete(athlete: Athlete,context: ModelContext){
        context.delete(athlete)
    }
    
    func updateAthleteName(athlete:Athlete,newName: String){
        athlete.athleteName = newName
    }
    
}
