//
//  SelectedMatchView.swift
//  Goat
//
//  Created by Andre on 04/12/26.
//

import SwiftUI
import SwiftData
import TipKit

/// Tela de acompanhamento detalhado e marcação de estatísticas por atleta em uma partida selecionada.
///
/// Combina o seletor de jogadores da divisão (``AthletePicker``) com o painel de incremento/decremento
/// de fundamentos (``SkillSelector``), sincronizando automaticamente os registros de ``AthleteMatches``
/// no SwiftData e permitindo encerrar ou reabrir a partida pela barra superior.
struct SelectedMatchView: View {
    /// Partida atualmente aberta para visualização ou coleta de estatísticas.
    var match: Matches
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    var matchService = MatchesService()
    @Query private var athleteMatches: [AthleteMatches]
    @State private var showAlert = false
    @State private var showAlertBack = false

    @State private var selectedAthlete: Athlete?
    @State private var selectedAthleteMatch: AthleteMatches?
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    private var isIpadLayout: Bool{
        horizontalSizeClass == .regular
    }
    
    private var createCourtTip: CourtTip = .init()

    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            Spacer()
            VStack(alignment: .leading) {
                VStack(alignment: .leading) {
                    Text("\(returnDate(in: match))")
                        .foregroundStyle(.action)
                        .font(FontesApp.title3)
                    Text("\(match.team.teamName) × \(match.opponentTeam)")
                        .font(FontesApp.largeTitle)
                        
                }
                .padding(.leading,32)
                Divider()
                    .padding(.horizontal,32)
                if isIpadLayout{
                    HStack {
                        AthletePicker(match: match, selectedAthlete: $selectedAthlete)
                            .padding(.trailing,32)
                        
                        if let selectedAthleteMatch {
                            SkillSelector(skillAthlete: selectedAthleteMatch)
                        }
                    }
                    .padding(.horizontal,32)
                }else{
                    VStack{
                            if let selectedAthleteMatch {
                                SkillSelector(skillAthlete: selectedAthleteMatch)
                            }
                        AthletePicker(match: match, selectedAthlete: $selectedAthlete)
                        }
                        .padding(.horizontal,32)
                    }
                }
            }
        .toolbar {
            if selectedAthleteMatch?.matches.status == .future{
                ToolbarItemGroup(placement: .topBarTrailing) {
                    NavigationLink(destination: DrawingCanvasView()){
                            Image(systemName: "sportscourt")
                    }
                    .glassEffect()
                    .popoverTip(createCourtTip)
                        Button {
                            showAlert = true
                        } label: {
                            Text("Encerrar Partida")
                                .font(.subheadline.bold())
                                .foregroundStyle(.white)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 12)
                                .background(Color.action)
                                .clipShape(RoundedRectangle(cornerRadius: 32))
                        }
                        .buttonStyle(.plain)
                 }
                .sharedBackgroundVisibility(.hidden)
            }else{
                ToolbarItemGroup(placement: .topBarTrailing) {
                    NavigationLink(destination: DrawingCanvasView()){
                            Image(systemName: "sportscourt")
                    }
                    .popoverTip(createCourtTip)
                        Button {
                            showAlert = true
                        } label: {
                            Text("Voltar Partida")
                                .font(.subheadline.bold())
                                .foregroundStyle(.white)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 12)
                                .background(Color.action)
                                .clipShape(RoundedRectangle(cornerRadius: 32))
                        }
                        .buttonStyle(.plain)
                 }
                .sharedBackgroundVisibility(.hidden)
            }
        }
        .alert(
            "Encerrar Partida?",
            isPresented: $showAlert,
        ) {
            Button("Voltar", role: .cancel) {}
            Button("Encerrar", role: .destructive) {
                matchService.changeMatchStatus(to: selectedAthleteMatch!.matches, status: .closed)
                dismiss()
            }
        } message: {
            Text("Tem certeza que deseja apagar a partida?")
        }
        .alert(
            "Voltar Partida?",
            isPresented: $showAlertBack,
        ) {
            Button("Não", role: .close) {}
            Button("Sim", role: .confirm) {
                matchService.changeMatchStatus(to: selectedAthleteMatch!.matches, status: .future)
                dismiss()
            }
        } message: {
            Text("Tem certeza que deseja voltar a partida?")
        }
        .onAppear {
            if selectedAthlete == nil {
                selectedAthlete = match.division.athlete?.first
            }
            syncAthleteMatch(for: selectedAthlete)
        }
        .onChange(of: selectedAthlete) { _, newAthlete in
            syncAthleteMatch(for: newAthlete)
        }
        }
    private func syncAthleteMatch(for athlete: Athlete?) {
        guard let athlete else {
            selectedAthleteMatch = nil
            return
        }

        if let existing = athleteMatches.first(where: {
            $0.athlete.athleteid == athlete.athleteid && $0.matches.id == match.id
        }) {
            selectedAthleteMatch = existing
        } else {
            let newRecord = AthleteMatches(
                athlete: athlete,
                matches: match,
                skills: [:]
            )
            context.insert(newRecord)
            selectedAthleteMatch = newRecord
        }
    }
}

