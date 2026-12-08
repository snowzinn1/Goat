//
//  TableAthlete.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import SwiftUI
import SwiftData

/// Tabela rolável que exibe as médias estatísticas por partida dos atletas de um time.
///
/// Utiliza ``TableAthleteViewModel`` para calcular médias de pontos, rebotes, assistências,
/// tocos, roubos de bola e erros a partir dos registros de ``AthleteMatches``, aplicando
/// os filtros e a ordenação configurados em ``AthleteViewModel``.
struct TableAthlete: View {
    /// Time cujos atletas serão listados na tabela.
    let team: Team
    /// Divisão opcional usada para restringir os atletas exibidos. Quando `nil`, lista todas as divisões do time.
    let selectedDivision: Division?
    /// Métrica estatística principal utilizada na ordenação das linhas.
    let sortMetrics: AthleteViewModel.SortMetrics
    /// Direção numérica (crescente ou decrescente) aplicada à métrica selecionada.
    let sortOrder: AthleteViewModel.SortOrder
    /// Critério de ordenação alfabética utilizado em caso de empate numérico.
    let sortNameAthlete: AthleteViewModel.SortNameAthlete
    let athleteServices = AthleteServices()
    @Query private var athleteMatches: [AthleteMatches]
    @Environment(\.modelContext) private var context
    @State private var athleteToEdit: Athlete?
    
    private let viewModel = TableAthleteViewModel()
    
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
        static let maximumHeight: CGFloat = 500
    }
    
    private var statistics: [UUID: [Skills: Double]] {
        let teamAthletesIDs = Set(team.athletes.map(\.athleteid))
        let matches = athleteMatches.filter { teamAthletesIDs.contains($0.athlete.athleteid) }
        
        return viewModel.calculateStatistics(athleteMatches: matches)
    }
    
    private var filteredAthletes: [Athlete] {
        viewModel.filteredAthletes(athletes: team.athletes, division: selectedDivision)
    }
    
    private var sortedAthletes: [Athlete] {
        viewModel.sortedAthletes(filteredAthletes, statistics: statistics, metric: sortMetrics.skill, order: sortOrder, nameOrder: sortNameAthlete)
    }
    
    private var tableHeight: CGFloat {
        viewModel.tableHeight(athleteCount: sortedAthletes.count, maximumHeight: Layout.maximumHeight)
    }
    
    var body: some View {
        if sortedAthletes.isEmpty {
            ContentUnavailableView("Nenhum atleta encontrado", systemImage: "person.3", description: Text("Este time ainda não possui atletas nesta divisão."))
                .frame(maxWidth: .infinity)
                .padding()
                .background(.surface)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        } else {
            VStack(spacing: 0) {
                headerRow

                List {
                    ForEach(sortedAthletes) { athlete in
                        row(for: athlete, statistics: statistics)
                            .listRowInsets(EdgeInsets())
                            .listRowBackground(Color.surface)
                            .listRowSeparator(.hidden)
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive) {
                                    athleteServices.deleteAthlete(of: athlete, context: context)
                                } label: {
                                    Label("Excluir", systemImage: "trash")
                                }

                                Button {
                                    athleteToEdit = athlete
                                } label: {
                                    Label("Editar", systemImage: "pencil")
                                }
                                .tint(.orange)
                            }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
            .frame(height: tableHeight)
            .background(.surface)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .sheet(item: $athleteToEdit) { athlete in
                SheetAddAthlete(
                    team: team,
                    athleteEditing: athlete
                )
            }
        }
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
    
    private func row(for athlete: Athlete, statistics: [UUID: [Skills: Double]]) -> some View {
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
            
            Text(athlete.division.name.rawValue)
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
    TableAthlete(
        team: PreviewData.team,
        selectedDivision: nil,
        sortMetrics: .points,
        sortOrder: .descending,
        sortNameAthlete: .az
    )
    .padding()
    .background(Color(.background))
    .modelContainer(previewContainer)
}
