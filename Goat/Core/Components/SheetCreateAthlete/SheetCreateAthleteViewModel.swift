//
//  SheetCreateAthleteViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//

import SwiftUI
import SwiftData
import Observation

@Observable
final class SheetCreateAthleteViewModel {

        private(set) var selectedIDs: Set<UUID> = []

        private let service: AthleteServices

        init(service: AthleteServices = AthleteServices()) {
            self.service = service
        }

        var hasSelection: Bool {
            !selectedIDs.isEmpty
        }

        func availableAthletes(from athletes: [Athlete]) -> [Athlete] {
            athletes
            .filter { $0.division == nil }
            .sorted { $0.athleteName.localizedCompare($1.athleteName) == .orderedAscending }
        }

        func isSelected(_ athlete: Athlete) -> Bool {
            selectedIDs.contains(athlete.athleteid)
        }

        func toggle(_ athlete: Athlete) {
            if selectedIDs.contains(athlete.athleteid) {
                selectedIDs.remove(athlete.athleteid)
            } else {
                selectedIDs.insert(athlete.athleteid)
            }
        }

        func addSelected(from athletes: [Athlete], to division: Division) {
            for athlete in athletes where selectedIDs.contains(athlete.athleteid) {
                service.changeDivision(to: division, of: athlete)
        }
    }
}
    


