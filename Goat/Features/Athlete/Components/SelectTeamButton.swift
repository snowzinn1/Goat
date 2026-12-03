//
//  SelectTeamButton.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import SwiftUI


struct SelectTeamButton : View {
    let teams: [Team]
    @Binding var selectedTeam: Team?
    
    var body: some View {
        Menu {
            ForEach(teams) { team in
                Button {
                    selectedTeam = team
                } label: {
                    Text(team.teamName)
                }
            }
        } label: {
            HStack {
                if let team = selectedTeam {
                    if let photoData = team.teamPhoto,
                       let uiImage = UIImage(data: photoData) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 36, height: 36)
                            .clipShape(Circle())
                    } else {
                        Image(systemName: "shield.fill")
                            .font(.title2)
                            .foregroundStyle(.secondary)
                    }
                    Text(team.teamName)
                        .font(FontesApp.body)
                        .foregroundStyle(.primary)
                } else {
                    Text("Selecione o time")
                        .font(FontesApp.body)
                        .foregroundStyle(.textTertiary)
                }
                Spacer()
                
                Image(systemName: "chevron.down")
                    .foregroundStyle(.textTertiary)
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity)
            .frame(minHeight: 59)
            .background(Color.separator)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}
//#Preview{
//    VStack(){
//        SelectTeamButton(
//            action: {}
//        )
//    }
//    .frame(width: 300)
//}
