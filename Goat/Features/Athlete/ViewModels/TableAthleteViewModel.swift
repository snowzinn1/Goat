//
//  TableAthleteViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import Foundation

struct TableAthleteViewModel {

    func calculateStatistics(
        athleteMatches: [AthleteMatches]
    ) -> [UUID: [Skills: Double]] {

        var statistics: [UUID: [Skills: Double]] = [:]

        for athleteMatch in athleteMatches {

            let athleteID = athleteMatch.athlete.athleteid

            for (skill, value) in athleteMatch.skills {

                statistics[athleteID, default: [:]][skill, default: 0] += value

            }
        }

        return statistics
    }
    
    func sortedAthletes(_ athletes: [Athlete]) -> [Athlete] {
            athletes.sorted {
                $0.athleteName.localizedCompare($1.athleteName) == .orderedAscending
            }
        }

        func formattedValue(
            for athlete: Athlete,
            skill: Skills,
            in statistics: [UUID: [Skills: Double]]
        ) -> String {
            let number = statistics[athlete.athleteid]?[skill] ?? 0
            return String(format: "%.0f", number)
        }
}



