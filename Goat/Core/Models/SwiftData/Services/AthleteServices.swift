//
//  AthleteServices.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import SwiftUI
import Foundation

struct AthleteServices {

    // MARK: - Create

    func createAthlete(
        athletePhoto: Data? = nil,
        athleteName: String,
        birthDate: Date,
        shirtNumber: Int,
        athletePosition: Positions,
        division: Division,
        context: ModelContext
    ) {
        let newAthlete = Athlete(
            athletePhoto: athletePhoto,
            athleteName: athleteName,
            birthDate: birthDate,
            shirtNumber: shirtNumber,
            athletePosition: athletePosition,
            division: division
        )

        context.insert(newAthlete)
    }

    // MARK: - Update

    func updateAthleteShirtNumber(
        of athlete: Athlete,
        newNumber: Int
    ) {
        let isNumberTaken = athlete.division.athlete?.contains {
            $0.shirtNumber == newNumber &&
            $0.athleteid != athlete.athleteid
        } ?? false

        guard !isNumberTaken else {
            print("Esse número já pertence a algum jogador")
            return
        }

        guard (0...99).contains(newNumber) else {
            print("Número inválido")
            return
        }

        athlete.shirtNumber = newNumber
    }

    func updatePosition(
        of athlete: Athlete,
        newPosition: Positions
    ) {
        athlete.athletePosition = newPosition
    }

    func updateAthleteName(
        of athlete: Athlete,
        newName: String
    ) {
        athlete.athleteName = newName
    }

    func changeDivision(
        of athlete: Athlete,
        to division: Division
    ) {
        athlete.division = division
    }

    // MARK: - Delete

    func deleteAthlete(
        of athlete: Athlete,
        context: ModelContext
    ) {
        if let relatedRecords = try? context.fetch(FetchDescriptor<AthleteMatches>()) {
            for record in relatedRecords where record.athlete.athleteid == athlete.athleteid {
                context.delete(record)
            }
        }
        context.delete(athlete)
    }
}
