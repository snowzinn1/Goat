//
//  CardTime.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 27/11/26.
//

import SwiftUI
import SwiftData

struct CardTime: View {
    let team: Team
    
    //p responsividade - regular é ipad
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    private var isIPadLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: isIPadLayout ? 12 : 8) {
            
            //conversão do tipo Data? da model para image nesse componente
            Group {
                if let photoData = team.teamPhoto, let uiImage = UIImage(data: photoData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                } else {
                    // Fallback se n tiver foto
                    ZStack {
                        Color.secondary.opacity(0.2)
                        Image(systemName: "shield.fill")
                            .font(isIPadLayout ? .title2 : .body)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .frame(width: isIPadLayout ? 68 : 52, height: isIPadLayout ? 68 : 52)
            .clipShape(Circle())
            

            VStack(alignment: .leading, spacing: 4) {
                Text(team.teamName)
                    .font(isIPadLayout ? FontesApp.title2 : FontesApp.title3)
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                
                Text("Veja as divisões e atletas desse time")
                    .font(isIPadLayout ? FontesApp.subheadline : FontesApp.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(isIPadLayout ? 24 : 16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .aspectRatio(1.55, contentMode: .fit)
        .background(Color("surface"))
        .clipShape(RoundedRectangle(cornerRadius: isIPadLayout ? 22 : 22, style: .continuous))
    }
}

//#Preview {
//    let sampleTeam = Team(
//        teamName: "Kapiva Basquete",
////        teamCategory: .male,
//        teamDivision: []
//    )
//
//    CardTime(team: sampleTeam)
//        .frame(width: 240)
//        .padding()
//        .background(Color("ScreenBackground"))
//}
