//
//  TableAthleteViewModelUnitTest.swift
//  GoatTests
//
//  Created by Andre on 08/12/26.
//

import CoreGraphics
import Foundation
import SwiftData
import Testing
@testable import Goat

@MainActor
struct TableAthleteViewModelUnitTest {
    let viewModel = TableAthleteViewModel()

    /// Cria um container em memória isolado para instanciar os modelos SwiftData nos testes.
    private func makeContainer() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(
            for: Athlete.self, Division.self, Team.self, Matches.self, Workouts.self, AthleteMatches.self,
            configurations: config
        )
    }

    @Test func testCalculateStatistics() throws {
        let container = try makeContainer()
        let context = container.mainContext

        // Lista vazia deve retornar dicionário vazio
        #expect(viewModel.calculateStatistics(athleteMatches: []).isEmpty)

        let division = Division(name: .sub15, category: .male)
        let team = Team(teamName: "Kapiva Basquete", teamDivision: [division])
        let atleta1 = Athlete(
            athleteName: "Zeca Brito",
            birthDate: .now,
            shirtNumber: 23,
            athletePosition: .shootingGuard,
            division: division,
            team: team
        )
        let atleta2 = Athlete(
            athleteName: "Lucas Santos",
            birthDate: .now,
            shirtNumber: 7,
            athletePosition: .smallForward,
            division: division,
            team: team
        )
        let partida1 = Matches(
            team: team,
            opponentTeam: "Raptors",
            championship: "Copa Estadual",
            date: .now,
            division: division,
            status: .closed
        )
        let partida2 = Matches(
            team: team,
            opponentTeam: "Falcões",
            championship: "Copa Estadual",
            date: .now,
            division: division,
            status: .closed
        )

        context.insert(division)
        context.insert(team)
        context.insert(atleta1)
        context.insert(atleta2)
        context.insert(partida1)
        context.insert(partida2)

        let statsAtleta1Jogo1 = AthleteMatches(
            athlete: atleta1,
            matches: partida1,
            skills: [.points: 20, .rebounds: 10, .assists: 4]
        )
        let statsAtleta1Jogo2 = AthleteMatches(
            athlete: atleta1,
            matches: partida2,
            skills: [.points: 30, .rebounds: 6, .assists: 8]
        )
        let statsAtleta2Jogo1 = AthleteMatches(
            athlete: atleta2,
            matches: partida1,
            skills: [.points: 15, .block: 3]
        )

        context.insert(statsAtleta1Jogo1)
        context.insert(statsAtleta1Jogo2)
        context.insert(statsAtleta2Jogo1)
        try context.save()

        let resultado = viewModel.calculateStatistics(
            athleteMatches: [statsAtleta1Jogo1, statsAtleta1Jogo2, statsAtleta2Jogo1]
        )

        // Médias do atleta 1 em 2 partidas: (20+30)/2 = 25, (10+6)/2 = 8, (4+8)/2 = 6
        #expect(resultado[atleta1.athleteid]?[.points] == 25.0)
        #expect(resultado[atleta1.athleteid]?[.rebounds] == 8.0)
        #expect(resultado[atleta1.athleteid]?[.assists] == 6.0)

        // Médias do atleta 2 em 1 partida: 15 e 3
        #expect(resultado[atleta2.athleteid]?[.points] == 15.0)
        #expect(resultado[atleta2.athleteid]?[.block] == 3.0)
    }

    @Test func testFilteredAthletes() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let sub15 = Division(name: .sub15, category: .male)
        let sub18 = Division(name: .sub18, category: .male)
        let sub20Vazia = Division(name: .sub20, category: .male)

        let atleta1 = Athlete(athleteName: "Zeca", birthDate: .now, shirtNumber: 23, athletePosition: .shootingGuard, division: sub15)
        let atleta2 = Athlete(athleteName: "Lucas", birthDate: .now, shirtNumber: 7, athletePosition: .smallForward, division: sub15)
        let atleta3 = Athlete(athleteName: "Pedro", birthDate: .now, shirtNumber: 15, athletePosition: .center, division: sub18)

        context.insert(sub15)
        context.insert(sub18)
        context.insert(sub20Vazia)
        context.insert(atleta1)
        context.insert(atleta2)
        context.insert(atleta3)
        try context.save()

        let todos = [atleta1, atleta2, atleta3]

        // Sem divisão selecionada (nil): retorna todos os atletas
        let semFiltro = viewModel.filteredAthletes(athletes: todos, division: nil)
        #expect(semFiltro.count == 3)

        // Filtrando pela Sub-15: retorna apenas os 2 atletas correspondentes
        let filtradosSub15 = viewModel.filteredAthletes(athletes: todos, division: sub15)
        #expect(filtradosSub15.count == 2)
        #expect(filtradosSub15.allSatisfy { $0.division.id == sub15.id })

        // Filtrando por divisão sem atletas: retorna lista vazia
        let filtradosSub20 = viewModel.filteredAthletes(athletes: todos, division: sub20Vazia)
        #expect(filtradosSub20.isEmpty)
    }

    @Test func testSortedAthletesAndTieBreaker() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let division = Division(name: .sub15, category: .male)
        let bruno = Athlete(athleteName: "Bruno", birthDate: .now, shirtNumber: 8, athletePosition: .pointGuard, division: division)
        let ana = Athlete(athleteName: "Ana", birthDate: .now, shirtNumber: 10, athletePosition: .shootingGuard, division: division)
        let carlos = Athlete(athleteName: "Carlos", birthDate: .now, shirtNumber: 15, athletePosition: .center, division: division)
        let diegoSemStats = Athlete(athleteName: "Diego", birthDate: .now, shirtNumber: 4, athletePosition: .smallForward, division: division)

        context.insert(division)
        context.insert(bruno)
        context.insert(ana)
        context.insert(carlos)
        context.insert(diegoSemStats)
        try context.save()

        let atletas = [bruno, ana, carlos, diegoSemStats]

        // Ana e Bruno empatam com 20.0 pontos; Carlos tem 30.0; Diego não tem registro (assume 0.0)
        let statistics: [UUID: [Skills: Double]] = [
            bruno.athleteid: [.points: 20.0],
            ana.athleteid: [.points: 20.0],
            carlos.athleteid: [.points: 30.0]
        ]

        // 1. Decrescente com desempate A -> Z
        let descAZ = viewModel.sortedAthletes(
            atletas,
            statistics: statistics,
            metric: .points,
            order: .descending,
            nameOrder: .az
        )
        #expect(descAZ.map(\.athleteName) == ["Carlos", "Ana", "Bruno", "Diego"])

        // 2. Decrescente com desempate Z -> A
        let descZA = viewModel.sortedAthletes(
            atletas,
            statistics: statistics,
            metric: .points,
            order: .descending,
            nameOrder: .za
        )
        #expect(descZA.map(\.athleteName) == ["Carlos", "Bruno", "Ana", "Diego"])

        // 3. Crescente com desempate A -> Z
        let ascAZ = viewModel.sortedAthletes(
            atletas,
            statistics: statistics,
            metric: .points,
            order: .ascending,
            nameOrder: .az
        )
        #expect(ascAZ.map(\.athleteName) == ["Diego", "Ana", "Bruno", "Carlos"])
    }

    @Test func testFormattedValue() throws {
        let container = try makeContainer()
        let context = container.mainContext

        let division = Division(name: .sub15, category: .male)
        let atleta = Athlete(athleteName: "Zeca", birthDate: .now, shirtNumber: 23, athletePosition: .shootingGuard, division: division)
        let atletaSemRegistro = Athlete(athleteName: "Novo", birthDate: .now, shirtNumber: 9, athletePosition: .center, division: division)

        context.insert(division)
        context.insert(atleta)
        context.insert(atletaSemRegistro)
        try context.save()

        let statistics: [UUID: [Skills: Double]] = [
            atleta.athleteid: [.points: 12.5, .rebounds: 8.36]
        ]

        #expect(viewModel.formattedValue(for: atleta, skill: .points, in: statistics) == "12.5")
        #expect(viewModel.formattedValue(for: atleta, skill: .rebounds, in: statistics) == "8.4")
        #expect(viewModel.formattedValue(for: atleta, skill: .assists, in: statistics) == "0.0")
        #expect(viewModel.formattedValue(for: atletaSemRegistro, skill: .points, in: statistics) == "0.0")
    }

    @Test func testTableHeight() {
        // Sem atletas: altura zero
        #expect(viewModel.tableHeight(athleteCount: 0) == 0)

        // Abaixo do limite máximo (50 cabeçalho + count * 75 por linha)
        #expect(viewModel.tableHeight(athleteCount: 1) == 125)
        #expect(viewModel.tableHeight(athleteCount: 3) == 275)

        // Acima do limite máximo padrão (500pt) e de um limite customizado (300pt)
        #expect(viewModel.tableHeight(athleteCount: 10) == 500)
        #expect(viewModel.tableHeight(athleteCount: 4, maximumHeight: 300) == 300)
    }
}
