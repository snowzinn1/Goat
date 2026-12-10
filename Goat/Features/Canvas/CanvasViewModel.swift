//
//  CanvasViewModel.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import Foundation
import Observation
import SwiftUI

/// Representa uma peça tática individual posicionada sobre o quadro da quadra.
struct CourtToken: Identifiable {
    /// Identifica a peça durante o arraste, mesmo quando várias representam a mesma posição.
    let id = UUID()
    /// Posição de ``Positions`` usada para gerar a sigla exibida na peça.
    let position: Positions
}

/// ViewModel observável responsável pelo gerenciamento das peças táticas (``CourtToken``) e animações de exclusão na quadra.
///
/// Controla a adição, remoção individual e limpeza completa dos tokens na prancheta tática,
/// além de calcular coordenadas relativas e estados visuais de animação do ícone de lixeira.
///
/// ### Exemplo de uso
/// ```swift
/// @State private var viewModel = CanvasViewModel()
///
/// viewModel.addToken(.pointGuard)
/// let sigla = viewModel.definePositionAbreviation(to: Positions.shootingGuard.rawValue)
/// ```
///
/// ## Topics
///
/// ### Estado dos Tokens e Lixeira
/// - ``tokens``
/// - ``isDeleting``
/// - ``isTrashOpen``
/// - ``isTrashBouncing``
/// - ``tokensContainerOrigin``
/// - ``trashButtonCenter``
/// - ``trashMouthLocation``
///
/// ### Operações com Tokens
/// - ``addToken(_:)``
/// - ``deleteToken(_:)``
/// - ``clearTokens()``
/// - ``setTrashOpen(_:)``
/// - ``definePositionAbreviation(to:)``
@Observable
final class CanvasViewModel {
    /// Lista de peças táticas atualmente dispostas sobre a quadra.
    var tokens: [CourtToken] = []
    /// Indica se uma animação de remoção em lote está em andamento.
    var isDeleting = false
    /// Indica se a tampa do ícone de lixeira está aberta visualmente.
    var isTrashOpen = false
    /// Indica se o ícone de lixeira está executando a animação de impacto (*bounce*) após descartar itens.
    var isTrashBouncing = false
    /// Origem do contêiner de peças no espaço de coordenadas `canvasSpace`.
    var tokensContainerOrigin: CGPoint = .zero
    /// Centro da lixeira em `canvasSpace`, antes da conversão para as coordenadas das peças.
    var trashButtonCenter: CGPoint = .zero

    /// Coordenada relativa da abertura da lixeira dentro do espaço de coordenadas do contêiner de tokens.
    var trashMouthLocation: CGPoint {
        CGPoint(
            x: trashButtonCenter.x - tokensContainerOrigin.x - 2,
            y: trashButtonCenter.y - tokensContainerOrigin.y - 6
        )
    }

    /// Gera uma abreviação de duas letras a partir do nome da posição do atleta.
    ///
    /// Para nomes compostos separados por hífen (como `"Ala-armador"` ou `"Ala-Pivô"`), utiliza a
    /// inicial de cada palavra. Para posições de uma só palavra,
    /// retorna os dois primeiros caracteres do texto.
    ///
    /// - Parameter position: Nome de uma posição de ``Positions``, como `Armador` ou `Ala-Pivô`.
    /// - Returns: Sigla com a capitalização original, como `Aa` para Ala-armador ou `Pi` para Pivô.
    func definePositionAbreviation(to position: String) -> String {
        var indexTraco = 0
        for i in position.enumerated() {
            if i.element == "-" {
                indexTraco = i.offset
            }
        }
        print(position[position.startIndex])
        print(position.index(position.startIndex, offsetBy: indexTraco))
        if indexTraco > 0 {
            return "\(position[position.startIndex])\(position[position.index(position.startIndex, offsetBy: indexTraco + 1)])"
        } else {
            return "\(position[position.startIndex])\(position[position.index(position.startIndex, offsetBy: 1)])"
        }
    }

    /// Adiciona uma nova peça tática da posição informada ao quadro, caso nenhuma exclusão em massa esteja ativa.
    ///
    /// - Parameter position: Posição (``Positions``) do token a ser adicionado.
    func addToken(_ position: Positions) {
        guard !isDeleting else { return }
        tokens.append(CourtToken(position: position))
    }

    /// Atualiza o estado de abertura visual da lixeira com animação elástica.
    ///
    /// - Parameter open: `true` para abrir a tampa da lixeira; `false` para fechá-la.
    func setTrashOpen(_ open: Bool) {
        guard !isDeleting else { return }
        withAnimation(.spring(response: 0.24, dampingFraction: 0.65)) {
            isTrashOpen = open
        }
    }

    /// Remove um token específico do quadro e aciona a animação de fechamento e impacto da lixeira.
    ///
    /// - Parameter token: Instância de ``CourtToken`` a ser descartada.
    func deleteToken(_ token: CourtToken) {
        tokens.removeAll { $0.id == token.id }

        withAnimation(.spring(response: 0.28, dampingFraction: 0.52)) {
            isTrashOpen = false
            isTrashBouncing = true
        } completion: {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                self.isTrashBouncing = false
            }
        }
    }

    /// Remove as peças ao fim da animação de descarte coletivo.
    ///
    /// Com a quadra vazia, apenas movimenta a tampa. Durante uma remoção em lote
    /// ou enquanto a tampa está aberta, ignora novos pedidos de limpeza.
    func clearTokens() {
        guard !isDeleting, !isTrashOpen else { return }

        if tokens.isEmpty {
            withAnimation(.spring(response: 0.22, dampingFraction: 0.6)) {
                isTrashOpen = true
            } completion: {
                withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) {
                    self.isTrashOpen = false
                }
            }
            return
        }

        withAnimation(.spring(response: 0.24, dampingFraction: 0.65)) {
            isTrashOpen = true
        }

        withAnimation(.easeIn(duration: 0.45), completionCriteria: .logicallyComplete) {
            isDeleting = true
        } completion: {
            self.tokens.removeAll()
            self.isDeleting = false

            withAnimation(.spring(response: 0.28, dampingFraction: 0.52)) {
                self.isTrashOpen = false
                self.isTrashBouncing = true
            } completion: {
                withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                    self.isTrashBouncing = false
                }
            }
        }
    }
}
