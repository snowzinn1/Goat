//
//  PreviewsData.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import Foundation

struct PreviewData {

    static let divisions = [
        Division(name: .sub12, category: .male),
        Division(name: .sub15, category: .female)
    ]

    static let team = Team(
        teamName: "kapiva",
        teamDivision: divisions
    )

    static let athletes = [
        Athlete(
            athletePhoto: nil,
            athleteName: "zeca brito",
            age: 20,
            height: 1.98,
            shirtNumber: 23,
            athletePosition: .shootingGuard,
            division: divisions[0]
        ),
        
        Athlete(
            athletePhoto: nil,
            athleteName: "neymar brito",
            age: 20,
            height: 1.98,
            shirtNumber: 23,
            athletePosition: .shootingGuard,
            division: divisions[0]
        )
    ]

    static let matches = Matches(
        team: team,
        opponentTeam: "uspa",
        championship: "copinha",
        date: .now,
        division: divisions[0],
        status: .future
    )

    static let athleteMatches = [
        AthleteMatches(
            athlete: athletes[0],
            matches: matches,
            skills: [
                .points: 20,
                .rebounds: 10,
                .assists: 10,
                .block: 4,
                .steal: 2,
                .turnovers: 5
            ]
        ),
        AthleteMatches(
            athlete: athletes[1],
            matches: matches,
            skills: [
                .points: 20,
                .rebounds: 10,
                .assists: 10,
                .block: 4,
                .steal: 2,
                .turnovers: 5
            ]
        )
    ]
}
