//
//  DrawingCanvasView.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import PencilKit
import SwiftUI

/// Tela da prancheta tática interativa que combina desenho livre com peças móveis de jogadores.
///
/// Renderiza a imagem da quadra adaptada ao esquema de cores claro/escuro, sobrepõe a área de
/// desenho do PencilKit (``CanvasView``), gerencia peças arrastáveis (``PositionToken``) e oferece
/// barra inferior para adição (``BarAddToken``) e exclusão animada (``AnimatedTrashIcon``).
struct DrawingCanvasView: View {
    /// ViewModel responsável pelos tokens posicionados na quadra e estados da lixeira.
    @State private var viewModel = CanvasViewModel()
    /// Instância subjacente do `PKCanvasView` para captura dos traços.
    @State private var canvasView = PKCanvasView()
    /// Controla a visibilidade da paleta de ferramentas do PencilKit.
    @State private var showToolPicker = true
    /// Esquema de cores atual do sistema para alternar entre quadra clara e escura.
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            VStack(spacing: 12) {
                Spacer()
                Image(colorScheme == .light ? .court : .blackCourt)
                    .resizable()
                    .scaledToFill()
                    .overlay {
                        CanvasView(canvasView: $canvasView, showToolPicker: showToolPicker)
                    }
                    .clipped()
                ZStack {
                    ForEach(viewModel.tokens) { token in
                        PositionToken(
                            position: token.position.rawValue,
                            tokenLocation: CGPoint(x: 592, y: -288),
                            isDeleting: viewModel.isDeleting,
                            trashLocation: viewModel.trashMouthLocation,
                            onHoverTrashChanged: viewModel.setTrashOpen,
                            onDelete: {
                                viewModel.deleteToken(token)
                            }
                        )
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .onGeometryChange(for: CGPoint.self) { proxy in
                    proxy.frame(in: .named("canvasSpace")).origin
                } action: { newOrigin in
                    viewModel.tokensContainerOrigin = newOrigin
                }
                .zIndex(1)
                HStack {
                    Spacer()
                    BarAddToken(onAddToken: viewModel.addToken)
                    Spacer()
                    Button(action: viewModel.clearTokens) {
                        AnimatedTrashIcon(
                            isOpen: viewModel.isTrashOpen,
                            isBouncing: viewModel.isTrashBouncing
                        )
                        .frame(width: 70, height: 70)
                    }
                    .glassEffect()
                    .onGeometryChange(for: CGPoint.self) { proxy in
                        let frame = proxy.frame(in: .named("canvasSpace"))
                        return CGPoint(x: frame.midX, y: frame.midY)
                    } action: { newCenter in
                        viewModel.trashButtonCenter = newCenter
                    }
                }
                .padding(32)
            }
        }
        .coordinateSpace(.named("canvasSpace"))
    }
}

#Preview {
    DrawingCanvasView()
}
