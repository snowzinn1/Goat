//
//  BannerTeam.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import SwiftUI

struct BannerTeam: View {
    let team: Team
    
    var body: some View {
        VStack{
            Group {
                if let photoData = team.teamPhoto, let uiImage = UIImage(data: photoData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                } else {
                    ZStack {
                        Color.secondary.opacity(0.2)
                        Image(systemName: "shield.fill")
                            .font(FontesApp.title1)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .frame(width:100,height:100)
            .clipShape(Circle())
        }
        Text(team.teamName)
            .font(FontesApp.title1)
    }
}

#Preview {
    let sampleTeam = Team(
        teamName: "Kapiva Basquete",
        teamDivision: []
    )
    BannerTeam(team: sampleTeam)
}
