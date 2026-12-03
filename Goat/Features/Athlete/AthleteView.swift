//
//  Atleta.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 27/11/26.
//


import SwiftUI
import SwiftData

struct AthleteView: View {
    @Query private var teams: [Team]
    
    @State private var selectedTeam: Team?
    
    var body: some View {
        ZStack {
            Color(.background)
            VStack {
                if let selectedTeam {
                    BannerTeam(team: selectedTeam)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 20)
                    HStack {
                        SelectTeamButton(
                            teams: teams,
                            selectedTeam: $selectedTeam
                        )
                        
                        .frame(width: 354)
                        Spacer()
                    }
                    .padding(.leading, 20)
                } else {
                    emptyCard
                }
            }
        }
    }
    
    private var emptyCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "basketball.fill")
                .font(.system(size: 28))
            
            Text("Nenhum time selecionado")
                .font(FontesApp.title1)
            
            Text("Selecione um time no campo abaixo para aparecer os dados dos atletas.")
                .font(FontesApp.callout)
                .foregroundStyle(.textPrimary)
            
            SelectTeamButton(
                teams: teams,
                selectedTeam: $selectedTeam
            )
            if let selectedTeam {
                BannerTeam(team: selectedTeam)
            }
        }
        .padding(24)
        .frame(width: 560)
        .background(.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
        
}
    
#Preview {
    let container = try! ModelContainer(
        for: Team.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )

    let sampleTeam = Team(
        teamName: "Kapiva Basquete",
        teamDivision: []
    )

    container.mainContext.insert(sampleTeam)

    return AthleteView()
        .modelContainer(container)
}
