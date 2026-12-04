//
//  ButtonComponent.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 29/11/26.
//

import SwiftUI

struct ComponentButton: View {

    enum ButtonColor {
        case action
        case selector

        var color: Color {
            switch self {
            case .action: Color.action
            case .selector: Color.selection
            }
        }

        var contentColor: Color {
            switch self {
            case .action: Color.white
            case .selector: Color.action
            }
        }
    }

    var textButton: String = "Continuar"
    let action: () -> Void
    var iconeButton: String? = nil
    var buttonColor: ButtonColor = .action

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
            .foregroundStyle(buttonColor.contentColor)
            .background(buttonColor.color)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        ComponentButton(action: {})

        ComponentButton(
            textButton: "Adicionar",
            action: {},
            iconeButton: "plus",
            buttonColor: .selector
        )
    }
    .padding()
}
