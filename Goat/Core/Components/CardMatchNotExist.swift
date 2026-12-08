//
//  CardMatchNotExist.swift
//  Goat
//
//  Created by Andre on 02/12/26.
//

import SwiftUI
/// Cartão de estado vazio exibido quando ainda não existem partidas cadastradas.
///
/// Apresenta um ícone ilustrativo, título, descrição orientativa e um ``ComponentButton``
/// para iniciar a criação de uma nova partida.
struct CardMatchNotExist: View{
    /// Título principal exibido no estado vazio.
    @State var cardTitle : String = ""
    /// Texto explicativo exibido abaixo do título.
    @State var cardDescription: String = ""
    /// Rótulo do botão de ação primária do cartão.
    @State var cardButtonName: String = ""
    /// Closure executada ao tocar no botão de criação.
    @State var action: () -> Void
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    private var isIpadLayout: Bool{
        horizontalSizeClass == .regular
    }
    var body: some View{
        GeometryReader{ geometry in
            VStack(spacing: 20){
                Image(systemName: "basketball.fill")
                    .font(FontesApp.largeTitle)
                    .foregroundStyle(Color.primary)
                Text(cardTitle)
                    .font(FontesApp.largeTitle)
                Text(cardDescription)
                    .font(FontesApp.subheadline)
                ComponentButton(textButton: cardButtonName,action: action,iconeButton: "plus")
            }
            .padding(12)
            .frame(width: isIpadLayout ? geometry.size.width * 0.8 : geometry.size.width * 0.9, height: isIpadLayout ? geometry.size.height * 0.8 : geometry.size.height * 0.5)
            .background(Color.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview {
    CardMatchNotExist(cardTitle: "Nenhuma partida Ativa", cardDescription: "As partidas em andamento aparecerão aqui. Crie uma partida para começar", cardButtonName: "Adicionar Partida", action:{
        print("Adicionou")
    })
}
