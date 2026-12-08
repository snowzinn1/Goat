//
//  CriarPartida.swift
//  Goat
//
//  Created by Andre on 02/12/26.
//

import SwiftUI
import SwiftData

/// Formulário modal (`sheet`) utilizado tanto para criar uma nova partida quanto para editar uma existente.
///
/// Quando ``match`` é `nil`, opera em modo de criação (`"Nova Partida"`) inserindo um novo registro
/// com status ``Status/future`` via ``MatchesService``. Quando ``match`` recebe uma instância existente,
/// preenche os campos atuais e atualiza o confronto correspondente.
struct CriarPartida: View {
    private var matchService = MatchesService()
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @Query(sort: \Team.teamName) private var teams: [Team]
    
    /// Partida em edição. Quando `nil`, o formulário cria uma nova partida.
    var match: Matches? = nil
    @State private var selectedTeam: Team?
    @State private var selectedDivision: Division?
    @State private var opponent = ""
    @State private var championsShip = ""
    @State private var selectedDate = Date.now
    

    var body: some View {
        NavigationStack {
            VStack(alignment:.leading,spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Nome do time")
                        .font(FontesApp.headline)
                        .foregroundStyle(Color.textPrimary)
                    Picker("Nome do time", selection: $selectedTeam) {
                        ForEach(teams) { team in
                            Text(team.teamName)
                                .tag(Team?.some(team))
                        }
                    }
                    .pickerStyle(.menu)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                VStack(alignment: .leading, spacing: 8) {
                    Text("Divisão")
                        .font(FontesApp.headline)
                        .foregroundStyle(Color.textPrimary)

                    Picker("Divisão", selection: $selectedDivision) {
                        ForEach(selectedTeam?.teamDivision ?? []) { division in
                            Text(division.name.rawValue)
                                .tag(Division?.some(division))
                        }
                    }
                    .pickerStyle(.menu)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                VStack(alignment: .leading, spacing: 8) {
                    Text("Nome do adversário")
                        .font(FontesApp.headline)
                        .foregroundStyle(Color.textPrimary)

                    TextField("Digite aqui o adversário", text: $opponent)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .frame(height: 60)
                        .background(Color.cardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                VStack(alignment: .leading, spacing: 8) {
                    Text("Nome do campeonato")
                        .font(FontesApp.headline)
                        .foregroundStyle(Color.textPrimary)

                    TextField("Digite aqui o campeonato", text: $championsShip)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .frame(height: 60)
                        .background(Color.cardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                VStack(alignment: .leading,spacing: 8){
                    Text("Data")
                        .font(FontesApp.headline)
                        .foregroundStyle(Color.textPrimary)
                    DatePicker(selection: $selectedDate, in: ...Date.distantFuture, displayedComponents: .date){}
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            .navigationTitle(match == nil ? "Nova Partida" : "Editar Partida    " )
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                if match != nil{
                    selectedTeam = match?.team
                    selectedDivision = match?.division
                    opponent = match?.opponentTeam ?? ""
                    championsShip = match?.championship ?? ""
                }
                if selectedTeam == nil {
                    selectedTeam = teams.first
                }
                if selectedDivision == nil {
                    selectedDivision = selectedTeam?.teamDivision.first
                }
            }
            .onChange(of: selectedTeam) { _, newTeam in
                selectedDivision = newTeam?.teamDivision.first
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("", systemImage: "xmark") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("", systemImage: "checkmark") {
                        guard let selectedTeam, let selectedDivision else { return }
                        if let match {
                            matchService.updateChampionshipName(in: match, to: championsShip)
                            matchService.updateOpponentName(in: match, to: opponent)
                            matchService.updateTeam(in: match, to: selectedTeam)
                            matchService.updateDivision(in: match, to: selectedDivision)
                            matchService.updateDate(in: match, to: selectedDate)
                        } else {
                            matchService.createMatch(
                                team: selectedTeam,
                                opponentTeam: opponent,
                                championship: championsShip,
                                date: selectedDate,
                                division: selectedDivision,
                                status: .future,
                                in: context
                            )
                        }
                        try? context.save()
                        dismiss()
                    }
                    .disabled(selectedTeam == nil || selectedDivision == nil || opponent.isEmpty || championsShip.isEmpty)
                }
            }
        }
    }
}

#Preview {
    CriarPartida()
        .modelContainer(previewContainer)
}
