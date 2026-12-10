//
//  SelectedDivisionViewModelUnitTest.swift
//  GoatTests
//
//  Created by Andre on 08/12/26.
//

import Foundation
import SwiftData
import Testing
@testable import Goat

@MainActor
struct SelectedDivisionViewModelUnitTest {

    /// Cria um container em memória isolado para instanciar os modelos SwiftData nos testes.
    private func makeContainer() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(
            for: Athlete.self, Division.self, Team.self, Matches.self, AthleteMatches.self,
            configurations: config
        )
    }

    @Test func testFiltragemPorDivisao() throws {
        let container = try makeContainer()
        let context = container.mainContext
        let viewModel = SelectedDivisionViewModel()

        let sub15 = Division(name: .sub15, category: .male)
        let sub18 = Division(name: .sub18, category: .male)
        let sub20Vazia = Division(name: .sub20, category: .female)

        let atletaSub15A = Athlete(athleteName: "Zeca", birthDate: .now, shirtNumber: 23, athletePosition: .shootingGuard, division: sub15)
        let atletaSub15B = Athlete(athleteName: "Lucas", birthDate: .now, shirtNumber: 7, athletePosition: .smallForward, division: sub15)
        let atletaSub18 = Athlete(athleteName: "Pedro", birthDate: .now, shirtNumber: 15, athletePosition: .center, division: sub18)

        context.insert(sub15)
        context.insert(sub18)
        context.insert(sub20Vazia)
        context.insert(atletaSub15A)
        context.insert(atletaSub15B)
        context.insert(atletaSub18)
        try context.save()

        let todos = [atletaSub15A, atletaSub15B, atletaSub18]

        // Deve retornar apenas os atletas vinculados à Sub-15
        let resultadoSub15 = viewModel.atletasFiltradosEOrdenados(de: todos, para: sub15)
        #expect(resultadoSub15.count == 2)
        #expect(resultadoSub15.allSatisfy { $0.division.id == sub15.id })

        // Divisão sem atletas ou entrada vazia deve retornar array vazio
        #expect(viewModel.atletasFiltradosEOrdenados(de: todos, para: sub20Vazia).isEmpty)
        #expect(viewModel.atletasFiltradosEOrdenados(de: [], para: sub15).isEmpty)
    }

    @Test func testOrdenacaoPorNumeroCamisa() throws {
        let container = try makeContainer()
        let context = container.mainContext
        let viewModel = SelectedDivisionViewModel()

        let sub15 = Division(name: .sub15, category: .male)
        let sub18 = Division(name: .sub18, category: .male)

        let camisa23 = Athlete(athleteName: "Zeca", birthDate: .now, shirtNumber: 23, athletePosition: .shootingGuard, division: sub15)
        let camisa7 = Athlete(athleteName: "Lucas", birthDate: .now, shirtNumber: 7, athletePosition: .smallForward, division: sub15)
        let camisa15 = Athlete(athleteName: "Pedro", birthDate: .now, shirtNumber: 15, athletePosition: .center, division: sub15)
        let atletaOutraDivisao = Athlete(athleteName: "Outro", birthDate: .now, shirtNumber: 1, athletePosition: .pointGuard, division: sub18)

        context.insert(sub15)
        context.insert(sub18)
        for atleta in [camisa23, camisa7, camisa15, atletaOutraDivisao] {
            context.insert(atleta)
        }
        try context.save()

        let todos = [camisa23, camisa7, camisa15, atletaOutraDivisao]

        // 1. Menor número de camisa para o maior (.camisaMenor)
        viewModel.ordemSelecionada = .camisaMenor
        let crescente = viewModel.atletasFiltradosEOrdenados(de: todos, para: sub15)
        #expect(crescente.map(\.shirtNumber) == [7, 15, 23])

        // 2. Maior número de camisa para o menor (.camisaMaior)
        viewModel.ordemSelecionada = .camisaMaior
        let decrescente = viewModel.atletasFiltradosEOrdenados(de: todos, para: sub15)
        #expect(decrescente.map(\.shirtNumber) == [23, 15, 7])
    }

    @Test func testOrdenacaoAlfabetica() throws {
        let container = try makeContainer()
        let context = container.mainContext
        let viewModel = SelectedDivisionViewModel()

        // O padrão inicial deve ser ordem alfabética crescente (.alfabeticaAZ)
        #expect(viewModel.ordemSelecionada == .alfabeticaAZ)

        let sub15 = Division(name: .sub15, category: .male)
        let zeca = Athlete(athleteName: "Zeca", birthDate: .now, shirtNumber: 23, athletePosition: .shootingGuard, division: sub15)
        let ana = Athlete(athleteName: "Ana", birthDate: .now, shirtNumber: 10, athletePosition: .pointGuard, division: sub15)
        let lucas = Athlete(athleteName: "Lucas", birthDate: .now, shirtNumber: 7, athletePosition: .smallForward, division: sub15)

        context.insert(sub15)
        context.insert(zeca)
        context.insert(ana)
        context.insert(lucas)
        try context.save()

        let todos = [zeca, ana, lucas]

        // 1. Ordem alfabética A -> Z (.alfabeticaAZ)
        let ordemAZ = viewModel.atletasFiltradosEOrdenados(de: todos, para: sub15)
        #expect(ordemAZ.map(\.athleteName) == ["Ana", "Lucas", "Zeca"])

        // 2. Ordem alfabética Z -> A (.alfabeticaZA)
        viewModel.ordemSelecionada = .alfabeticaZA
        let ordemZA = viewModel.atletasFiltradosEOrdenados(de: todos, para: sub15)
        #expect(ordemZA.map(\.athleteName) == ["Zeca", "Lucas", "Ana"])
    }
}
