//
//  Divisao.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

@Model
class Division{
    
    var id: UUID
    var name: Divisions
    @Relationship(deleteRule: .cascade, inverse: \Athlete.division)
    var athlete: [Athlete]?
    @Relationship(deleteRule: .cascade, inverse: \Workouts.division)
    var workouts: [Workouts]?
    @Relationship(deleteRule: .cascade, inverse: \Matches.division)
    var matches: [Matches]?
    var category: Category
    
    init(name: Divisions,category: Category) {
        self.id = UUID()
        self.name = name
        self.category = category
    }
}
