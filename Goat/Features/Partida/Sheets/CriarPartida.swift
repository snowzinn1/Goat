//
//  CriarPartida.swift
//  Goat
//
//  Created by Andre on 02/12/26.
//

import SwiftUI

struct CriarPartida: View{
    private var matchService = MatchesService()
    @Environment(\.dismiss) private var dismiss
    @State var team: Team
    @State var opponent: String
    @State var championsShip: String
    @State var division = Division(name: .sub12, category: .female)
    @State var athlete = Athlete(athleteName: "Junior", age: 12, height: 1.80, shirtNumber: 12, athletePosition: .shootingGuard)
    var body: some View{
        NavigationStack {
                   VStack(spacing: 16) {
                       Button("Confirmar ação") {
                           dismiss()
                       }
                       .buttonStyle(.borderedProminent)

                       Button("Excluir", role: .destructive) {
                           dismiss()
                       }
                   }
                   .navigationTitle("Ações")
                   .toolbar {
                       ToolbarItem(placement: .cancellationAction) {
                           Button("",systemImage:"xmark"){
                               dismiss()
                           }
                           Button("",systemImage: "checkmark"){
//                               matchService.createMatch(team: team, opponentTeam: opponent, championship: <#T##String#>, date: <#T##Date#>, division: <#T##Division#>, status: <#T##Status#>, in: context)
                           }
                       }
                   }
               }
    }
}
