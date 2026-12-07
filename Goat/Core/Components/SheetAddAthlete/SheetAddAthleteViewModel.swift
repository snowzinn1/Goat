//
//  SheetAddAthleteViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//
import SwiftUI
import SwiftData
import PhotosUI
import Observation

@Observable
final class SheetAddAthleteViewModel {
    
    var athleteDivision: Division?
    var athletePhoto: Data?
    var athleteName = ""
    var birthDate = Date()
    var shirtNumber = "0"
    var athletePosition: Positions?

    // MARK: - Validation

    var canSave: Bool {
        let hasValidName = !athleteName.trimmingCharacters(in: .whitespaces).isEmpty
        let hasValidPosition = athletePosition != nil
        let hasValidShirtNumber = parsedShirtNumber != nil
        let hasValidBirthDate = birthDate <= Date()
        let hasDivision = athleteDivision != nil
        return hasValidName &&
               hasValidPosition &&
               hasValidShirtNumber &&
                hasDivision &&
               hasValidBirthDate
    }

    
    private var parsedShirtNumber: Int? {
        guard let number = Int(shirtNumber),
              number >= 0,
              number <= 99 else {
            return nil
        }

        return number
    }

    // MARK: - Photo

    func loadPhoto(from item: PhotosPickerItem) async {
        athletePhoto = try? await item.loadTransferable(type: Data.self)
    }

    // MARK: - Save

    func save(context: ModelContext,team: Team) -> Bool {
        guard canSave,
              let division = athleteDivision,
              let athletePosition,
              let number = parsedShirtNumber else {
            return false
        }

        let athlete = Athlete(
            athletePhoto: athletePhoto,
            athleteName: athleteName.trimmingCharacters(in: .whitespaces),
            birthDate: birthDate,
            shirtNumber: number,
            athletePosition: athletePosition,
            division: division,
            team: team
        )

        context.insert(athlete)

        return true
    }
}
