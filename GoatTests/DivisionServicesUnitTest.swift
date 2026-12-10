//
//  DivisionServicesUnitTest.swift
//  GoatTests
//
//  Created by Andre on 08/12/26.
//

import Foundation
import SwiftData
import Testing
@testable import Goat

@MainActor
struct DivisionServicesUnitTest {
    let divisionServices = DivisionServices()

    /// Cria um container em memória isolado para cada teste.
    private func makeContainer() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(
            for: Athlete.self, Division.self, Team.self, Matches.self, AthleteMatches.self,
            configurations: config
        )
    }

    @Test func testAddAthlete() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let division = Division(name: .sub15, category: .male)
        context.insert(division)

        let novoAtleta = Athlete(
            athleteName: "Zeca Brito",
            birthDate: .now,
            shirtNumber: 23,
            athletePosition: .shootingGuard,
            division: division
        )

        divisionServices.addAthlete(athlete: novoAtleta, in: context)
        try context.save()

        let atletasSalvos = try context.fetch(FetchDescriptor<Athlete>())
        #expect(atletasSalvos.count == 1)
        #expect(atletasSalvos.contains {
            $0.athleteid == novoAtleta.athleteid &&
            $0.athleteName == "Zeca Brito" &&
            $0.division.id == division.id
        })
    }

    @Test func testUpdateDivision() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let divisaoExistente = Division(name: .sub15, category: .male)
        let divisaoReferencia = Division(name: .sub18, category: .male)
        context.insert(divisaoExistente)

        divisionServices.updateDivision(division: divisaoExistente, to: divisaoReferencia)
        try context.save()

        #expect(divisaoExistente.name == .sub18)
    }
}
