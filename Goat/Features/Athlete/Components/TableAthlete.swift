//
//  TableAthlete.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import SwiftUI

struct TableAthlete: View {

    private let viewModel = TableAthleteViewModel()

    private let athletes = PreviewData.athletes
    private let athleteMatches = PreviewData.athleteMatches

    private let statColumns: [(title: String, skill: Skills)] = [
        ("PTS", .points),
        ("REB", .rebounds),
        ("AST", .assists),
        ("BLOQ", .block),
        ("STL", .steal),
        ("TO", .turnovers)
    ]

    private enum Layout {
        static let divisionWidth: CGFloat = 140
        static let statWidth: CGFloat = 100
        static let horizontalPadding: CGFloat = 24
    }

    private var statistics: [UUID: [Skills: Double]] {
        viewModel.calculateStatistics(athleteMatches: athleteMatches)
    }

    var body: some View {
        let statistics = statistics

        ScrollView {
            LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                Section {
                    ForEach(viewModel.sortedAthletes(athletes)) { athlete in
                        row(for: athlete, statistics: statistics)
                    }
                } header: {
                    headerRow
                }
            }
        }
        .background(.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private var headerRow: some View {
        HStack(spacing: 0) {
            Text("Nome ↓")
                .frame(maxWidth: .infinity, alignment: .leading)

            Text("DIVISÃO")
                .frame(width: Layout.divisionWidth, alignment: .leading)

            ForEach(statColumns, id: \.title) { column in
                Text(column.title)
                    .frame(width: Layout.statWidth, alignment: .leading)
            }
        }
        .font(FontesApp.caption)
        .foregroundStyle(.textTertiary)
        .padding(.horizontal, Layout.horizontalPadding)
        .padding(.vertical, 16)
        .background(Color.separator)
    }

    private func row(
        for athlete: Athlete,
        statistics: [UUID: [Skills: Double]]
    ) -> some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                Text(athlete.athleteName)
                    .font(FontesApp.subheadline)
                    .foregroundStyle(.textPrimary)

                Text("#\(athlete.shirtNumber) · \(athlete.athletePosition.rawValue)")
                    .font(FontesApp.caption)
                    .foregroundStyle(.textTertiary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Text(athlete.division?.name.rawValue ?? "Sem divisão")
                .font(FontesApp.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.textTertiary)
                .frame(width: Layout.divisionWidth, alignment: .leading)

            ForEach(statColumns, id: \.title) { column in
                Text(viewModel.formattedValue(for: athlete, skill: column.skill, in: statistics))
                    .font(FontesApp.body)
                    .fontWeight(.semibold)
                    .foregroundStyle(.textPrimary)
                    .frame(width: Layout.statWidth, alignment: .leading)
            }
        }
        .padding(.horizontal, Layout.horizontalPadding)
        .padding(.vertical, 20)
    }
}

#Preview {
    TableAthlete()
        .padding()
        .background(Color(.background))
}
