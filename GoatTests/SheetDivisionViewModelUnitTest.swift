//
//  SheetDivisionViewModelUnitTest.swift
//  GoatTests
//
//  Created by Andre on 09/12/26.
//

import Foundation
import SwiftData
import Testing
@testable import Goat

@MainActor
struct SheetDivisionViewModelUnitTest {

    /// Cria um container em memória isolado para cada teste.
    private func makeContainer() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(
            for: Athlete.self, Division.self, Team.self, Matches.self, AthleteMatches.self,
            configurations: config
        )
    }

    @Test func testCannotCreateDuplicateDivisionWithSameCategory() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let team = Team(teamName: "Goat FC", teamDivision: [])
        let existingDivision = Division(name: .sub15, category: .male)
        team.teamDivision.append(existingDivision)
        context.insert(team)
        context.insert(existingDivision)
        try context.save()

        let viewModel = SheetDivisionViewModel()
        viewModel.division = .sub15
        viewModel.category = .male

        // Não deve permitir salvar divisão + categoria já existentes
        #expect(!viewModel.canSave(for: team))
        #expect(!viewModel.save(context: context, team: team))
        #expect(team.teamDivision.count == 1)

        // Deve permitir criar a mesma divisão em outra categoria
        viewModel.category = .female
        #expect(viewModel.canSave(for: team))
        #expect(viewModel.save(context: context, team: team))
        #expect(team.teamDivision.count == 2)
    }

    @Test func testAvailableDivisionsHidesAlreadyCreatedDivisions() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let team = Team(teamName: "Goat FC", teamDivision: [])
        let sub15Male = Division(name: .sub15, category: .male)
        let sub17Male = Division(name: .sub17, category: .male)
        let sub17Female = Division(name: .sub17, category: .female)
        team.teamDivision.append(contentsOf: [sub15Male, sub17Male, sub17Female])
        context.insert(team)

        let viewModel = SheetDivisionViewModel()

        // Sem categoria selecionada: sub17 foi criada em todas as categorias, então não aparece; sub15 ainda tem feminino disponível
        let availableWithoutCategory = viewModel.availableDivisions(for: team)
        #expect(!availableWithoutCategory.contains(.sub17))
        #expect(availableWithoutCategory.contains(.sub15))

        // Com categoria masculina selecionada: sub15 e sub17 já existem no masculino, então não aparecem
        viewModel.category = .male
        let availableMale = viewModel.availableDivisions(for: team)
        #expect(!availableMale.contains(.sub15))
        #expect(!availableMale.contains(.sub17))
        #expect(availableMale.contains(.sub12))

        // Com categoria feminina selecionada: sub15 ainda não foi criada no feminino, então aparece; sub17 não aparece
        viewModel.category = .female
        let availableFemale = viewModel.availableDivisions(for: team)
        #expect(availableFemale.contains(.sub15))
        #expect(!availableFemale.contains(.sub17))
    }

    @Test func testAvailableCategoriesHidesAlreadyCreatedCategoriesForDivision() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let team = Team(teamName: "Goat FC", teamDivision: [])
        let sub18Male = Division(name: .sub18, category: .male)
        team.teamDivision.append(sub18Male)
        context.insert(team)

        let viewModel = SheetDivisionViewModel()
        viewModel.division = .sub18

        let availableCategories = viewModel.availableCategories(for: team)
        #expect(!availableCategories.contains(.male))
        #expect(availableCategories.contains(.female))
    }
}
