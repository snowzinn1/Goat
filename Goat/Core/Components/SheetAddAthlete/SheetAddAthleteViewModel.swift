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
    
    
    var athletePhoto: Data?
    var athleteName = ""
    var birthDate = Date()
    var height = ""
    var shirtNumber = "0"
    var athletePosition: Positions?
    var athleteDivision: Division?
    
    
    
    var canSave: Bool {
        !athleteName.trimmingCharacters(in: .whitespaces).isEmpty &&
        athletePosition != nil &&
        parsedHeight != nil &&
        athleteDivision != nil &&
        parsedShirtNumber != nil &&
        birthDate <= Date()
        
    }
    
    private var parsedHeight: Double? {
        let value = height.trimmingCharacters(in: .whitespaces)
        
        
        if value.isEmpty {
            return 0
        }
        
        return Double(value.replacingOccurrences(of: ",", with: "."))
    }
    
    private var parsedShirtNumber: Int? {
        guard let number = Int(shirtNumber), number >= 0 else {
            return nil
        }
        
        return number
    }
    
    

    func loadPhoto(from item: PhotosPickerItem) async {
        athletePhoto = try? await item.loadTransferable(type: Data.self)
    }
    
    
    
    func save(context: ModelContext) -> Bool {
        guard canSave,
              let athletePosition,
              let athleteHeight = parsedHeight,
              let atheletedivision = athleteDivision,
              let number = parsedShirtNumber else {
            return false
        }
        
        let age = Calendar.current.dateComponents(
            [.year],
            from: birthDate,
            to: Date()
        ).year ?? 0
        
        let athlete = Athlete(
            athletePhoto: athletePhoto,
            athleteName: athleteName.trimmingCharacters(in: .whitespaces),
            age: age,
            height: athleteHeight,
            shirtNumber: number,
            athletePosition: athletePosition,
            
        )
        
        context.insert(athlete)
        
        return true
    }
}
