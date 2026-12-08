//
//  CardMatch.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import SwiftData
import SwiftUI

/// Cartão visual que resume as informações principais de uma partida (``Matches``).
///
/// Apresenta a data formatada, o confronto entre o time principal e o adversário,
/// o nome do campeonato e etiquetas de categoria e divisão com efeito translúcido.
struct CardMatch: View{
    /// Partida cujos dados serão exibidos no cartão.
    var match : Matches
    
    var body: some View{
        
        
        VStack(alignment:.leading){
            HStack{
                VStack(alignment: .leading,spacing: 0){
                    Text("\(returnDate(in: match))")
                        .foregroundStyle(.action)
                        .font(FontesApp.title2)
                    HStack{
                        Text("\(match.team.teamName)")
                            .font(FontesApp.largeTitle)
                            .foregroundStyle(Color.textPrimary)
                        Text("×")
                            .font(FontesApp.largeTitle)
                            .foregroundStyle(Color.textPrimary)

                        Text("\(match.opponentTeam)")
                            .font(FontesApp.largeTitle)
                            .foregroundStyle(Color.textPrimary)

                    }
                    Text("Campeonato: \(match.championship)")
                        .font(FontesApp.title2)
                        .foregroundStyle(Color.textPrimary)

                    HStack{
                        Text("\(match.division.category.rawValue)")
                            .foregroundStyle(Color.textPrimary)
                            .padding(.vertical,5)
                            .padding(.horizontal,10)
                            .glassEffect()
                        Text("\(match.division.name.rawValue)")
                            .foregroundStyle(Color.textPrimary)
                            .padding(.vertical,5)
                            .padding(.horizontal)
                            .glassEffect()
                    }
                    
                }
                .padding()
                Spacer()
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .frame(height: 185)
        .background(Color.separator)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        
    }
}

/// Formata a data de uma partida no padrão `"dd/MM/yyyy"`.
///
/// - Parameter match: Instância de ``Matches`` cuja data será formatada.
/// - Returns: String representando a data no formato dia/mês/ano.
func returnDate(in match: Matches) -> String{
    let dateFormatter = DateFormatter()
       dateFormatter.dateFormat = "dd/MM/yyyy"
       let date = dateFormatter.string(from: match.date)
    return date
}


#Preview {
    CardMatch(match: PreviewData.matches[0])
        .padding()
        .modelContainer(previewContainer)
}


