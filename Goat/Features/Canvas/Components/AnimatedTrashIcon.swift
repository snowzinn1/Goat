//
//  AnimatedTrashIcon.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import SwiftUI

/// Ícone vetorial animado de lixeira com tampa articulada utilizado na prancheta tática.
///
/// Reage visualmente à aproximação ou exclusão de tokens inclinando a tampa quando ``isOpen``
/// é `true` e aplicando efeito elástico de escala quando ``isBouncing`` está ativo.
struct AnimatedTrashIcon: View {
    /// Indica se a tampa da lixeira deve ser renderizada aberta.
    var isOpen: Bool
    /// Indica se a lixeira está executando o pulso de impacto (*bounce*) após excluir itens.
    var isBouncing: Bool = false

    var body: some View {
        VStack(spacing: 2.5) {
            // Tampa articulada
            VStack(spacing: 0) {
                UnevenRoundedRectangle(
                    topLeadingRadius: 3,
                    bottomLeadingRadius: 0,
                    bottomTrailingRadius: 0,
                    topTrailingRadius: 3
                )
                .frame(width: 11, height: 3.5)

                Capsule()
                    .frame(width: 30, height: 4)
            }
            .rotationEffect(.degrees(isOpen ? 42 : 0), anchor: .bottomTrailing)
            .offset(x: isOpen ? 2 : 0, y: isOpen ? -3 : 0)

            TrashCanBodyShape()
                .frame(width: 25, height: 26)
                .overlay {
                    HStack(spacing: 4.5) {
                        ForEach(0..<3, id: \.self) { _ in
                            Capsule()
                                .frame(width: 2.4, height: 15)
                                .blendMode(.destinationOut)
                        }
                    }
                }
                .compositingGroup()
        }
        .foregroundStyle(Color.red)
        .rotationEffect(.degrees(isOpen ? -6 : 0))
        .scaleEffect(isBouncing ? 1.16 : (isOpen ? 1.06 : 1.0))
    }
}

/// Contorno da lixeira, desenhado separadamente para permitir a rotação da tampa.
private struct TrashCanBodyShape: Shape {
    /// Traça as laterais inclinadas e arredonda os cantos da base dentro do retângulo fornecido.
    func path(in rect: CGRect) -> Path {
        let inset: CGFloat = 2.5
        let radius: CGFloat = 4.5
        var path = Path()

        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addArc(
            tangent1End: CGPoint(x: rect.maxX - inset, y: rect.maxY),
            tangent2End: CGPoint(x: rect.midX, y: rect.maxY),
            radius: radius
        )
        path.addArc(
            tangent1End: CGPoint(x: rect.minX + inset, y: rect.maxY),
            tangent2End: CGPoint(x: rect.minX, y: rect.minY),
            radius: radius
        )
        path.closeSubpath()

        return path
    }
}
