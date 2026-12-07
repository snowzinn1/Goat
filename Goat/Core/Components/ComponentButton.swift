//
//  ButtonComponent.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 29/11/26.
//

import SwiftUI
///Botão Principal usado  para as ações primarias do app
///Ocupa toda a largura do frame disponível com uma altura de 44
///
/// Recebe texto, ação, ícone e cor
///
///Botão padrão sem ação embutida
/// ```
/// ComponentButton(
///textButton: "Adicionar",
///action: {},
///iconeButton: "plus",
///buttonColor: .selector
///)
///```
///Botão com ação embutida
///```
///ComponentButton(
///textButton: "Adicionar",
///action: {print("Item Adicionado")},
///iconeButton: "plus",
///buttonColor: .selector
///)
///```
struct ComponentButton: View {
    
    /// Estilos visuais disponíveis para o ``ComponentButton``.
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
///Texto exibido dentro do botão. Padrão é "Continuar"
    var textButton: String = "Continuar"
    
///Closure executada quando o usuário toca no botão
    let action: () -> Void
    
///Icone exibido dentro do botão
    var iconeButton: String? = nil
    
///Cor exibida no background do botão. Padrão é .action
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
