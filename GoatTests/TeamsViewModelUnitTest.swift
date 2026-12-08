//
//  TeamsViewModelUnitTest.swift
//  GoatTests
//
//  Created by Andre on 08/12/26.
//

import Foundation
import SwiftData
import Testing
@testable import Goat

@MainActor
struct TeamsViewModelUnitTest {

    /// Cria um container em memória isolado para instanciar os modelos SwiftData nos testes.
    private func makeContainer() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(
            for: Athlete.self, Division.self, Team.self, Matches.self, AthleteMatches.self,
            configurations: config
        )
    }

    @Test func testOrdenarPorDataCriacao() throws {
        let container = try makeContainer()
        let context = container.mainContext
        let viewModel = TeamsViewModel()

        // Critério padrão deve iniciar em .maisRecente
        #expect(viewModel.ordemSelecionada == .maisRecente)

        let timeAntigo = Team(teamName: "Time Antigo", teamDivision: [])
        let timeMedio = Team(teamName: "Time Médio", teamDivision: [])
        let timeRecente = Team(teamName: "Time Recente", teamDivision: [])

        timeAntigo.dataCriacao = Date(timeIntervalSince1970: 1_796_700_000)
        timeMedio.dataCriacao = Date(timeIntervalSince1970: 1_796_800_000)
        timeRecente.dataCriacao = Date(timeIntervalSince1970: 1_796_900_000)

        context.insert(timeAntigo)
        context.insert(timeMedio)
        context.insert(timeRecente)
        try context.save()

        let listaOriginal = [timeMedio, timeAntigo, timeRecente]

        // 1. Mais recente primeiro (.maisRecente)
        viewModel.ordemSelecionada = .maisRecente
        let maisRecentes = viewModel.ordenar(listaOriginal)
        #expect(maisRecentes.map(\.teamName) == ["Time Recente", "Time Médio", "Time Antigo"])

        // 2. Mais antiga primeiro (.maisAntiga)
        viewModel.ordemSelecionada = .maisAntiga
        let maisAntigas = viewModel.ordenar(listaOriginal)
        #expect(maisAntigas.map(\.teamName) == ["Time Antigo", "Time Médio", "Time Recente"])
    }

    @Test func testOrdenarAlfabetica() throws {
        let container = try makeContainer()
        let context = container.mainContext
        let viewModel = TeamsViewModel()

        // Lista vazia deve retornar array vazio sem erros
        #expect(viewModel.ordenar([]).isEmpty)

        let timeZ = Team(teamName: "Zebras", teamDivision: [])
        let timeA = Team(teamName: "Alpha", teamDivision: [])
        let timeK = Team(teamName: "Kapiva", teamDivision: [])

        context.insert(timeZ)
        context.insert(timeA)
        context.insert(timeK)
        try context.save()

        let listaOriginal = [timeZ, timeA, timeK]

        // 1. Ordem alfabética A -> Z (.alfabeticaAZ)
        viewModel.ordemSelecionada = .alfabeticaAZ
        let ordemAZ = viewModel.ordenar(listaOriginal)
        #expect(ordemAZ.map(\.teamName) == ["Alpha", "Kapiva", "Zebras"])

        // 2. Ordem alfabética Z -> A (.alfabeticaZA)
        viewModel.ordemSelecionada = .alfabeticaZA
        let ordemZA = viewModel.ordenar(listaOriginal)
        #expect(ordemZA.map(\.teamName) == ["Zebras", "Kapiva", "Alpha"])
    }
}
