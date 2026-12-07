//
//  PreviewsData.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import Foundation
import SwiftData
struct PreviewData {
    
    static let divisions = [
        Division(name: .sub12, category: .male),
        Division(name: .sub15, category: .female)
    ]
    
    static let team: Team = {
        let team = Team(teamName: "Kapiva Basquete", teamDivision: divisions)
        
        let athletes = [
            Athlete(
                athleteName: "Zeca Brito",
                birthDate: Calendar.current.date(byAdding: .year, value: -23, to: .now)!,
                shirtNumber: 23,
                athletePosition: .shootingGuard,
                division: divisions[0],
                team: team
            ),
            Athlete(
                athleteName: "Neymar Brito",
                birthDate: Calendar.current.date(byAdding: .year, value: -20, to: .now)!,
                shirtNumber: 10,
                athletePosition: .pointGuard,
                division: divisions[0],
                team: team
            ),
            Athlete(
                athleteName: "Lucas Santos",
                birthDate: Calendar.current.date(byAdding: .year, value: -18, to: .now)!,
                shirtNumber: 7,
                athletePosition: .smallForward,
                division: divisions[0],
                team: team
            ),
            Athlete(
                athleteName: "Pedro Henrique",
                birthDate: Calendar.current.date(byAdding: .year, value: -19, to: .now)!,
                shirtNumber: 15,
                athletePosition: .center,
                division: divisions[0],
                team: team
            ),
            Athlete(
                athleteName: "Gabriel Costa",
                birthDate: Calendar.current.date(byAdding: .year, value: -14, to: .now)!,
                shirtNumber: 8,
                athletePosition: .pointGuard,
                division: divisions[1],
                team: team
            ),
            Athlete(
                athleteName: "Matheus Lima",
                birthDate: Calendar.current.date(byAdding: .year, value: -15, to: .now)!,
                shirtNumber: 11,
                athletePosition: .shootingGuard,
                division: divisions[1],
                team: team
            )
        ]
        
        team.athletes = athletes
        
        return team
    }()
    
    static var athletes: [Athlete] {
        team.athletes
    }
    
    static let matches = [
        Matches(team: team, opponentTeam: "USPA", championship: "Copinha", date: .now, division: divisions[0], status: .future),
        Matches(team: team, opponentTeam: "Corinthians", championship: "Paulista", date: .now, division: divisions[0], status: .future),
        Matches(team: team, opponentTeam: "Santos", championship: "Copinha", date: .now, division: divisions[1], status: .future)
    ]
    
    static let athleteMatches: [AthleteMatches] = [
        AthleteMatches(athlete: athletes[0], matches: matches[0], skills: [.points: 30, .rebounds: 12, .assists: 8, .block: 3, .steal: 4, .turnovers: 2]),
        AthleteMatches(athlete: athletes[0], matches: matches[1], skills: [.points: 20, .rebounds: 10, .assists: 6, .block: 2, .steal: 3, .turnovers: 4]),
        
        AthleteMatches(athlete: athletes[1], matches: matches[0], skills: [.points: 15, .rebounds: 5, .assists: 12, .block: 1, .steal: 5, .turnovers: 3]),
        AthleteMatches(athlete: athletes[1], matches: matches[1], skills: [.points: 25, .rebounds: 8, .assists: 10, .block: 2, .steal: 2, .turnovers: 1]),
        
        AthleteMatches(athlete: athletes[2], matches: matches[0], skills: [.points: 12, .rebounds: 7, .assists: 4, .block: 1, .steal: 2, .turnovers: 3]),
        AthleteMatches(athlete: athletes[2], matches: matches[1], skills: [.points: 18, .rebounds: 9, .assists: 5, .block: 3, .steal: 1, .turnovers: 2]),
        
        AthleteMatches(athlete: athletes[3], matches: matches[0], skills: [.points: 8, .rebounds: 15, .assists: 2, .block: 5, .steal: 1, .turnovers: 2]),
        AthleteMatches(athlete: athletes[3], matches: matches[1], skills: [.points: 12, .rebounds: 13, .assists: 3, .block: 4, .steal: 2, .turnovers: 3]),
        
        AthleteMatches(athlete: athletes[4], matches: matches[2], skills: [.points: 22, .rebounds: 6, .assists: 9, .block: 2, .steal: 3, .turnovers: 2]),
        
        AthleteMatches(athlete: athletes[5], matches: matches[2], skills: [.points: 14, .rebounds: 11, .assists: 5, .block: 4, .steal: 2, .turnovers: 1])
    ]
    
}

@MainActor
let previewContainer: ModelContainer = {
    let schema = Schema([Team.self, Athlete.self, Division.self, AthleteMatches.self, Matches.self, Workouts.self])
    let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: schema, configurations: [configuration])

    let context = container.mainContext

    for division in PreviewData.divisions {
        context.insert(division)
    }

    context.insert(PreviewData.team)

    for athlete in PreviewData.athletes {
        context.insert(athlete)
    }

    for match in PreviewData.matches {
        context.insert(match)
    }

    for athleteMatch in PreviewData.athleteMatches {
        context.insert(athleteMatch)
    }

    return container
}()
