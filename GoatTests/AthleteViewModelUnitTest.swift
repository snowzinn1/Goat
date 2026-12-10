//
//  AthleteViewModelUnitTest.swift
//  GoatTests
//
//  Created by Andre on 08/12/26.
//

import Foundation
import SwiftData
import Testing
@testable import Goat

@MainActor
struct AthleteViewModelUnitTest {

    /// Cria um container em memória isolado para instanciar os modelos SwiftData nos testes.
    private func makeContainer() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(
            for: Athlete.self, Division.self, Team.self, Matches.self, AthleteMatches.self,
            configurations: config
        )
    }

    @Test func testInitAthleteViewModel() throws {
        let container = try makeContainer()
        let context = container.mainContext

        // 1. Inicialização padrão sem argumentos
        let defaultVM = AthleteViewModel()
        #expect(defaultVM.selectedTeamID == nil)
        #expect(defaultVM.selectedDivision == nil)
        #expect(defaultVM.sortMetrics == .points)
        #expect(defaultVM.sortNameAthlete == .az)
        #expect(defaultVM.sortOrder == .descending)

        // 2. Inicialização com um time pré-selecionado
        let team = Team(teamName: "Kapiva Basquete", teamDivision: [])
        context.insert(team)
        try context.save()

        let preselectedVM = AthleteViewModel(selectedTeam: team)
        #expect(preselectedVM.selectedTeamID == team.persistentModelID)
        #expect(preselectedVM.selectedDivision == nil)
    }

    @Test func testDeletedTeamIsNotResolvedWhenReturningToAthletes() throws {
        let container = try makeContainer()
        let context = container.mainContext
        let team = Team(teamName: "A", teamDivision: [])
        let other = Team(teamName: "B", teamDivision: [])
        context.insert(team)
        context.insert(other)
        try context.save()

        let viewModel = AthleteViewModel(selectedTeam: team)
        #expect(viewModel.selectedTeam(in: [other, team]) === team)
        context.delete(team)
        try context.save()

        let remaining = try context.fetch(FetchDescriptor<Team>())
        #expect(remaining.count == 1)
        #expect(viewModel.selectedTeam(in: remaining) == nil)
        viewModel.selectTeam(other)
        #expect(viewModel.selectedTeam(in: remaining) === other)
    }

    @Test func testSortMetricsSkillMapping() {
        #expect(AthleteViewModel.SortMetrics.points.skill == .points)
        #expect(AthleteViewModel.SortMetrics.rebounds.skill == .rebounds)
        #expect(AthleteViewModel.SortMetrics.assists.skill == .assists)
        #expect(AthleteViewModel.SortMetrics.block.skill == .block)
        #expect(AthleteViewModel.SortMetrics.steal.skill == .steal)
        #expect(AthleteViewModel.SortMetrics.turnovers.skill == .turnovers)

        // Garante que todos os casos de SortMetrics estão mapeados
        #expect(AthleteViewModel.SortMetrics.allCases.count == Skills.allCases.count)
    }

    @Test func testSelectTeamResetsDivision() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let sub15 = Division(name: .sub15, category: .male)
        let teamA = Team(teamName: "Kapiva", teamDivision: [sub15])
        let teamB = Team(teamName: "Falcões", teamDivision: [])
        context.insert(sub15)
        context.insert(teamA)
        context.insert(teamB)
        try context.save()

        let viewModel = AthleteViewModel(selectedTeam: teamA)
        viewModel.selectedDivision = sub15
        #expect(viewModel.selectedDivision?.id == sub15.id)

        // Trocar de time deve atualizar selectedTeam e redefinir selectedDivision para nil
        viewModel.selectTeam(teamB)
        #expect(viewModel.selectedTeamID == teamB.persistentModelID)
        #expect(viewModel.selectedDivision == nil)

        // Limpar o time selecionado (nil) também deve resetar selectedDivision
        viewModel.selectedDivision = sub15
        viewModel.selectTeam(nil)
        #expect(viewModel.selectedTeamID == nil)
        #expect(viewModel.selectedDivision == nil)
    }
}
