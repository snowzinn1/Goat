//
//  SheetDivisionViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI
import SwiftData
import Observation

@Observable
final class SheetDivisionViewModel {
    
    var division: DivisionsName?
    var category: CategoryName?
    
    var canSave: Bool {
        division != nil && category != nil
    }
    
    func save(context: ModelContext, team: Team) -> Bool {
        guard let division = division,
              let category = category,
              let divisionName = DivisionsName(rawValue: division.rawValue),
              let divisionCategory = CategoryName(rawValue: category.rawValue) else {
            return false
        }
        
        let newDivision = Division(
            name: divisionName,
            category: divisionCategory
        )
        
        team.teamDivision.append(newDivision)
        
        context.insert(newDivision)
        
        do {
            try context.save()
            return true
        } catch {
            print("Erro ao salvar divisão: \(error)")
            return false
        }
    }
}
