//
//  CardMatchNotExist.swift
//  Goat
//
//  Created by Andre on 02/12/26.
//

import SwiftUI
struct CardMatchNotExist: View{
    @State var cardTitle : String = ""
    @State var cardDescription: String = ""
    @State var cardButtonName: String = ""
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
            .frame(width: isIpadLayout ? geometry.size.width * 0.8 : geometry.size.width * 0.9, height: isIpadLayout ? geometry.size.height * 0.4 : geometry.size.height * 0.5)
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
