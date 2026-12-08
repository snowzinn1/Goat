//
//  AddTeamViewModelUnitTest.swift
//  GoatTests
//
//  Created by Andre on 08/12/26.
//

import Foundation
import SwiftData
import Testing
@testable import Goat

@MainActor
struct AddTeamViewModelUnitTest {

    /// Cria um container em memória isolado para cada teste.
    private func makeContainer() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(
            for: Athlete.self, Division.self, Team.self, Matches.self, AthleteMatches.self,
            configurations: config
        )
    }

    @Test func testCanSaveValidation() {
        let viewModel = AddTeamViewModel()

        // Estado inicial vazio
        #expect(!viewModel.canSave)

        // Apenas espaços e quebras de linha não devem habilitar salvamento
        viewModel.teamName = "   \n\t   "
        #expect(!viewModel.canSave)

        // Nome preenchido com caracteres válidos
        viewModel.teamName = "Kapiva Basquete"
        #expect(viewModel.canSave)
    }

    @Test func testSaveTeam() throws {
        let container = try makeContainer()
        let context = container.mainContext
        let viewModel = AddTeamViewModel()

        // 1. Tentativa inválida não deve salvar no contexto
        viewModel.teamName = "   "
        let salvouInvalido = viewModel.save(context: context)
        #expect(!salvouInvalido)
        #expect(try context.fetch(FetchDescriptor<Team>()).isEmpty)

        // 2. Salvamento válido aplicando trim no nome e preservando a foto
        let logoBytes = Data([0x01, 0x02, 0x03])
        viewModel.teamName = "  Kapiva Basquete \n "
        viewModel.teamPhoto = logoBytes

        let salvouValido = viewModel.save(context: context)
        #expect(salvouValido)

        let times = try context.fetch(FetchDescriptor<Team>())
        #expect(times.count == 1)

        let timeSalvo = try #require(times.first)
        #expect(timeSalvo.teamName == "Kapiva Basquete")
        #expect(timeSalvo.teamPhoto == logoBytes)
        #expect(timeSalvo.teamDivision.isEmpty)
    }
}
