//
//  BarAddToken.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import SwiftUI


/// Barra horizontal de botões para adicionar peças táticas de cada posição (``Positions``) à quadra.
///
/// Lista todas as posições do basquete com suas respectivas siglas de duas letras e aciona
/// ``onAddToken`` quando o usuário seleciona uma posição.
struct BarAddToken: View{
    /// ViewModel auxiliar usado para gerar as abreviações exibidas nos botões circulares.
    let canvasViewModel = CanvasViewModel()
    /// Closure chamada com a ``Positions`` escolhida ao tocar em um item da barra.
    let onAddToken: (Positions) -> Void
    var body: some View{
        HStack{
            ForEach(Positions.allCases, id: \.self) { position in
                Button{
                    onAddToken(position)
                }label: {
                    VStack{
                        Text("\(canvasViewModel.definePositionAbreviation(to: position.rawValue).uppercased())")
                            .padding()
                            .frame(width: 70,height: 70)
                            .font(FontesApp.largeTitle)
                            .foregroundStyle(Color.white)
                            .background(Color.black)
                            .clipShape(Circle())
                        Text(position.rawValue.uppercased())
                            .font(FontesApp.caption)
                            .foregroundStyle(Color.textPrimary)
                    }
                    .padding(.horizontal)
                }
               
            }
        }
        .padding()        
    }
}

