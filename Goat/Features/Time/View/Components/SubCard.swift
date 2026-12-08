//
//  SubCard.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI
import SwiftData

/// Cartão responsivo que representa uma subdivisão de um ``Team`` na grade de divisões.
///
/// Exibe o nome da divisão com chamada `"Ver atletas"`, ajustando tipografia e espaçamentos
/// automaticamente entre layouts `.regular` (iPad) e `.compact` (iPhone).
struct SubCard: View {
<<<<<<< HEAD
    let division: Division
=======
    /// Time ao qual a divisão exibida pertence.
    let team: Team
    /// Nome textual da divisão exibido em destaque no cartão.
    let nameDivision: String
>>>>>>> dev
    
    //p responsividade - regular é ipad e compact é iphone
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    private var isIPadLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: isIPadLayout ? 12 : 8) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(division.name.rawValue)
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
    SubCard(division: Division(name: .sub12, category: .male))
        .frame(width: 320)
        .padding()
}

    
    
    

