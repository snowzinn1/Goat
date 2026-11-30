//
//  WorkoutsNoView.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 30/11/26.
//

import SwiftUI

struct WorkoutsNoView: View {
    var body: some View {
        ZStack{
            Color(.background)
            VStack{
                HStack{
                    ComponentButton(
                        textButton: "Adicionar atleta",
                        action: {},
                        iconeButton: "plus"
                    )
                    .frame(width: 200)
                }
                VStack{
                    Image(systemName: "basketball.fill")
                        .font(.system(size: 28))
                    
                    Text("Nenhuma partida ativa")
                        .font(FontesApp.title1)
                    
                    Text("As partidas em andamento aparecerão aqui. Crie uma partida para começar.")
                        .font(FontesApp.callout)
                        .foregroundStyle(.textPrimary)
                    
                    ComponentButton(
                        textButton: "Adicionar Partida",
                        action: {},
                        iconeButton: "plus"
                    )
                    .frame(width: 400)
                }
                .frame(width: 560, height: 241)
                .background(.surface)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                
            }
        }
    }
}

#Preview {
    WorkoutsNoView()
}


