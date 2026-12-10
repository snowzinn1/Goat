//
//  AthleteCard.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 07/12/26.
//

import SwiftUI
import SwiftData

/// Cartão horizontal responsivo que apresenta a foto, nome, número da camisa e posição de um ``Athlete``.
///
/// Adapta dimensões de avatar e estilos tipográficos de ``FontesApp`` conforme a classe de tamanho
/// horizontal (`iPad` vs `iPhone`) e exibe um ícone padrão caso o atleta não possua foto cadastrada.
struct AthleteCard: View {
    
    /// Atleta cujas informações são exibidas no cartão.
    let athlete: Athlete
    
    //p responsividade - regular é ipad e compact é iphone
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    private var isIPadLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    var body: some View {
        HStack{
            Group {
                if let athletePhoto = athlete.athletePhoto, let uiImage = UIImage(data: athletePhoto) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                } else {
                    // Fallback se n tiver foto
                    ZStack {
                        Color.surfaceSecondary
                        Image(systemName: "person.fill")
                            .font(isIPadLayout ? .title2 : .body)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .frame(width: isIPadLayout ? 70 : 52, height: isIPadLayout ? 70 : 52)
            .clipShape(Circle())
            
            VStack (alignment: .leading){
                Text(athlete.athleteName)
                    .font(isIPadLayout ? FontesApp.title1 : FontesApp.title2)
                    .foregroundStyle(.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                
                HStack{
                    Text("#\(athlete.shirtNumber)")
                        .font(isIPadLayout ? FontesApp.callout : FontesApp.subheadline)
                        .foregroundStyle(.textSecondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                    
                    Text("•")
                            .font(isIPadLayout ? FontesApp.title2 : FontesApp.title3)
                            .foregroundStyle(.textSecondary)
                    
                    Text(athlete.athletePosition.rawValue)
                        .font(isIPadLayout ? FontesApp.callout : FontesApp.subheadline)
                        .foregroundStyle(.textSecondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    AthleteCard(athlete: PreviewData.athletes[0])
}



