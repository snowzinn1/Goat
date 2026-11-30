//
//  AthleteServices.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import SwiftUI
import Foundation

struct AthleteServices{
    
    
    
    func updateAthleteShirtNumber(of athlete:Athlete,newNumber: Int,context: ModelContext){
        guard let division = athlete.division else {
              return
           }
        let isNumberTaken = division.athlete?.contains { currentAthlete in
               currentAthlete.shirtNumber == newNumber && currentAthlete.id != athlete.id
           }
        guard isNumberTaken == false else{
            print("Esse número ja pertence a algum jogador")
            return
        }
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
    
    func updatePosition(of athlete: Athlete, newPosition: Positions){
        athlete.athletePosition = newPosition
    }
    
    func deleteAthlete(of athlete: Athlete,context: ModelContext){
        context.delete(athlete)
    }
    
    func updateAthleteName(of athlete:Athlete,newName: String){
        athlete.athleteName = newName
    }
    
    func changeDivision(to division: Division, of athlete: Athlete){
        athlete.division = division
    }
    
    func updateAthleteHeight(athlete: Athlete, in newHeight: Double){
        athlete.height = newHeight
    }
    
    func incrementSkill(athlete: Athlete, selectedSkill: Skills, to increment: Double){
        athlete.skills[selectedSkill]! += increment
            }
    func decrementSkill(athlete: Athlete, selectedSkill: Skills, to increment: Double){
        athlete.skills[selectedSkill]! -= increment
            }

    
    func createAthlete(athletePhoto: Data? = nil,athleteName: String,age: Int,height: Double,shirtNumber: Int,athletePosition: Positions,skills: [Skills: Double],division: Division? = nil,in context: ModelContext)  {
        let newAthlete = Athlete(athletePhoto: athletePhoto,athleteName: athleteName.trimmingCharacters(in: .whitespacesAndNewlines),age: age,height: height,shirtNumber: shirtNumber,athletePosition: athletePosition,skills: skills,division: division)
        context.insert(newAthlete)
        print("Atleta inserido")
    }
    
}
