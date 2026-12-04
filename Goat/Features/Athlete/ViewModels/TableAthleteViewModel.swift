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
        var matchesCount: [UUID: Int] = [:]

        for athleteMatch in athleteMatches {

            let athleteID = athleteMatch.athlete.athleteid

            matchesCount[athleteID, default: 0] += 1

            for (skill, value) in athleteMatch.skills {
                statistics[athleteID, default: [:]][skill, default: 0] += value
            }
        }

        for (athleteID, skills) in statistics {

            guard let totalMatches = matchesCount[athleteID],
                  totalMatches > 0 else {
                continue
            }

            for (skill, totalValue) in skills {
                statistics[athleteID]?[skill] = totalValue / Double(totalMatches)
            }
        }

        return statistics
    }

    func filteredAthletes(
        athletes: [Athlete],
        division: Division?
    ) -> [Athlete] {

        guard let division else {
            return athletes
        }

        return athletes.filter {
            $0.division?.id == division.id
        }
    }

    func sortedAthletes(
        _ athletes: [Athlete],
        statistics: [UUID: [Skills: Double]],
        metric: Skills,
        order: AthleteViewModel.SortOrder,
        nameOrder: AthleteViewModel.SortNameAthlete
    ) -> [Athlete] {

        athletes.sorted { first, second in

            let firstValue = statistics[first.athleteid]?[metric] ?? 0
            let secondValue = statistics[second.athleteid]?[metric] ?? 0

            if firstValue == secondValue {

                let comparison = first.athleteName.localizedCompare(second.athleteName)

                return nameOrder == .az
                    ? comparison == .orderedAscending
                    : comparison == .orderedDescending
            }

            return order == .ascending
                ? firstValue < secondValue
                : firstValue > secondValue
        }
    }

    func formattedValue(
        for athlete: Athlete,
        skill: Skills,
        in statistics: [UUID: [Skills: Double]]
    ) -> String {

        let number = statistics[athlete.athleteid]?[skill] ?? 0

        return String(format: "%.1f", number)
    }

    func tableHeight(
        athleteCount: Int,
        maximumHeight: CGFloat = 500
    ) -> CGFloat {

        guard athleteCount > 0 else {
            return 0
        }

        let headerHeight: CGFloat = 50
        let rowHeight: CGFloat = 75

        return min(
            headerHeight + CGFloat(athleteCount) * rowHeight,
            maximumHeight
        )
    }
}
