//
//  ButtonComponent.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 29/11/26.
//

import SwiftUI


struct ComponentButton: View {
    var textButton: String = "Continuar"
    let action: () -> Void
    var iconeButton: String? = nil

    var body: some View {
        Button(action: action) {
            HStack {
                if let iconeButton {
                    Image(systemName: iconeButton)
                }
                Text(LocalizedStringKey(textButton))
            }
            .font(FontesApp.headline)
            .fontWeight(.medium)
            .frame(maxWidth: .infinity)
            .frame(minHeight: 44)
            .foregroundStyle(.white)
            .background(Color.action)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        ComponentButton(action: {})

        // com ícone
        ComponentButton(
            textButton: "Adicionar",
            action: {},
            iconeButton: "plus"
        )
    }
    .padding()
}
