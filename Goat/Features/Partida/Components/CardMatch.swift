//
//  CardMatch.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import SwiftUI

struct CardMatch: View{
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
                        Text("×")
                            .font(FontesApp.largeTitle)
                        Text("\(match.opponentTeam)")
                            .font(FontesApp.largeTitle)
                    }
                    Text("Campeonato: \(match.championship)")
                        .font(FontesApp.title2)
                    HStack{
                        Text("\(match.division.category.rawValue)")
                            .padding(.vertical,5)
                            .padding(.horizontal,10)
                            .glassEffect()
                        Text("\(match.division.name.rawValue)")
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

func returnDate(in match: Matches) -> String{
    let dateFormatter = DateFormatter()
       dateFormatter.dateFormat = "dd/MM/yyyy"
       let date = dateFormatter.string(from: match.date)
    return date
}


#Preview {
    var teamMock = Team(teamName: "Kapiva", teamDivision: [])
    var divisionMock = Division(name: .sub12, category: .female)
    var mock = Matches(team: teamMock, opponentTeam: "DeAnas", championship: "Apple Baska", date: Date(), division: divisionMock, status: .future)
    CardMatch(match: mock)
}


