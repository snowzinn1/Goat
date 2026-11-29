//
//  AthleteUnitTests.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import Testing
import SwiftData
import SwiftUI
@testable import Goat
@MainActor
struct AthleteUnitTests{
    @Environment(\.modelContext) private var context
    
    //Teste de inserção de atleta ao banco
    @Test func insertAthlete() throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
              let container = try ModelContainer(for: Athlete.self, configurations: config)
              let context = container.mainContext
        let mock = Athlete(athleteName: "Deco", age: 20, height: 1.7, shirtNumber: 11, athletePosition: .armador, skills: [.skill1:10])
        context.insert(mock)
        try context.save()
        let descriptor = FetchDescriptor<Athlete>()
                let atletasSalvos = try context.fetch(descriptor)
                #expect(atletasSalvos.count == 1)
        #expect(atletasSalvos.first?.athleteName == "Deco")
        #expect(atletasSalvos.first?.age == 20)
    }
    
    //Teste de deleção de atleta do banco de dados
    @Test func deleteAthlete() throws{
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
              let container = try ModelContainer(for: Athlete.self, configurations: config)
              let context = container.mainContext
        let mock = Athlete(athleteName: "Deco", age: 20, height: 1.7, shirtNumber: 11, athletePosition: .armador, skills: [.skill1:10])
        context.delete(mock)
        try context.save()
        
        let descriptor = FetchDescriptor<Athlete>()
                let atletasSalvos = try context.fetch(descriptor)
                
                #expect(atletasSalvos.count == 0)
    }
    
}
