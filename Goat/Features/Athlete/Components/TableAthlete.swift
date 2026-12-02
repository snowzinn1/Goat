//
//  TableAthlete.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import SwiftUI

struct TableAthlete: View {

    private let viewModel = TableAthleteViewModel()

    private var athletes = PreviewData.athletes
    private var athleteMatches = PreviewData.athleteMatches

    private var statistics: [UUID: [Skills: Double]] {
        viewModel.calculateStatistics(
            athleteMatches: athleteMatches
        )
    }

    var body: some View {

        let statistics = statistics

        Table(athletes) {

            TableColumn("Nome ↓") { athlete in
                Text(athlete.athleteName)
            }

            TableColumn("DIVISÃO") { athlete in
                Text(athlete.division?.name.rawValue ?? "Sem divisão")
            }

            TableColumn("PTS") { athlete in
                Text("\(statistics[athlete.athleteid]?[.points] ?? 0, specifier: "%.0f")")
            }

            TableColumn("REB") { athlete in
                Text("\(statistics[athlete.athleteid]?[.rebounds] ?? 0, specifier: "%.0f")")
            }

            TableColumn("AST") { athlete in
                Text("\(statistics[athlete.athleteid]?[.assists] ?? 0, specifier: "%.0f")")
            }

            TableColumn("BLOQ") { athlete in
                Text("\(statistics[athlete.athleteid]?[.block] ?? 0, specifier: "%.0f")")
            }

            TableColumn("STL") { athlete in
                Text("\(statistics[athlete.athleteid]?[.steal] ?? 0, specifier: "%.0f")")
                }

            TableColumn("TO") { athlete in
                Text("\(statistics[athlete.athleteid]?[.turnovers] ?? 0, specifier: "%.0f")")
            }
        }
        .tableStyle(.inset)
    }
}

#Preview {
    TableAthlete()
       
    
}
