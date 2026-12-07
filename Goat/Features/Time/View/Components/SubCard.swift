//
//  SubCard.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI
import SwiftData

struct SubCard: View {
    let team: Team
    let nameDivision: String
    
    //p responsividade - regular é ipad e compact é iphone
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    private var isIPadLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: isIPadLayout ? 12 : 8) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(nameDivision)
                        .font(isIPadLayout ? FontesApp.title2 : FontesApp.title3)
                        .foregroundStyle(.textPrimary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                    
                    Text("Ver atletas")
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


#Preview {
    SubCard(team: PreviewData.team, nameDivision: "sub-12")
        .modelContainer(previewContainer)
}

    
    
    

