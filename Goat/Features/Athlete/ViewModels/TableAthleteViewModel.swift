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
}
