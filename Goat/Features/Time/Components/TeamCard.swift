//
//  CardTime.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 27/11/26.
//

import SwiftUI
import SwiftData

struct TeamCard: View {
    let team: Team
    
    //p responsividade - regular é ipad e compact é iphone
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    private var isIPadLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: isIPadLayout ? 12 : 8) {
            
            //conversão do tipo Data? da model para image nesse componente
            Group {
                if let teamPhoto = team.teamPhoto, let uiImage = UIImage(data: teamPhoto) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                } else {
                    // Fallback se n tiver foto
                    ZStack {
                        Color.surfaceSecondary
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
                    .foregroundStyle(.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                
                Text("Veja as divisões desse time.")
                    .font(isIPadLayout ? FontesApp.subheadline : FontesApp.caption)
                    .foregroundStyle(.textSecondary)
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

#Preview("iPad") {
    let sampleTeam = Team(
        teamName: "Kapiva Basquete",
        teamDivision: []
    )

    // 3. Atualizado para chamar a nova struct TeamCard no Preview
    TeamCard(team: sampleTeam)
        .environment(\.horizontalSizeClass, .regular)
        .frame(width: 320)
        .padding()
        .background(Color(.background))
}
