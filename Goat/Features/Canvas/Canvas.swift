//
//  Canvas.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//
import SwiftUI
import PencilKit

/// Ponte SwiftUI (`UIViewRepresentable`) que integra o `PKCanvasView` do PencilKit à prancheta tática.
///
/// Configura uma área de desenho transparente sobre a quadra com suporte a toque e Apple Pencil
/// (`drawingPolicy = .anyInput`), ferramenta inicial de caneta amarela e gerenciamento dinâmico
/// da paleta flutuante `PKToolPicker`.
///
/// ### Exemplo de uso
/// ```swift
/// @State private var pkCanvas = PKCanvasView()
/// @State private var mostrarFerramentas = true
///
/// CanvasView(
///     canvasView: $pkCanvas,
///     showToolPicker: mostrarFerramentas
/// )
/// ```
///
/// ## Topics
///
/// ### Configuração
/// - ``canvasView``
/// - ``showToolPicker``
///
/// ### Ciclo de Vida do UIViewRepresentable
/// - ``makeCoordinator()``
/// - ``makeUIView(context:)``
/// - ``updateUIView(_:context:)``
/// - ``Coordinator``
struct CanvasView: UIViewRepresentable {
    /// Instância compartilhada do `PKCanvasView` onde os traços do usuário são desenhados.
    @Binding var canvasView: PKCanvasView
    /// Controla se a paleta de ferramentas (`PKToolPicker`) deve estar visível e ativa.
    var showToolPicker: Bool

    /// Cria o coordenador responsável por manter a instância do `PKToolPicker` viva durante o ciclo da view.
    ///
    /// - Returns: Nova instância de ``Coordinator``.
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    /// Configura o `PKCanvasView` inicial com fundo transparente, política de entrada livre e ferramenta padrão.
    ///
    /// - Parameter context: Contexto do SwiftUI contendo o ``Coordinator`` associado.
    /// - Returns: A instância configurada de `PKCanvasView`.
    func makeUIView(context: Context) -> PKCanvasView {
        canvasView.backgroundColor = .clear
        canvasView.isOpaque = false
        canvasView.isScrollEnabled = false
        canvasView.drawingPolicy = .anyInput
        canvasView.tool = PKInkingTool(.pen, color: .yellow, width: 6)

        let toolPicker = context.coordinator.toolPicker
        toolPicker.setVisible(showToolPicker, forFirstResponder: canvasView)
        toolPicker.addObserver(canvasView)
        

        if showToolPicker {
            DispatchQueue.main.async {
                canvasView.becomeFirstResponder()
            }
        }

        return canvasView
    }

    /// A cada atualização, mostra a paleta e dá foco à área de desenho se ``showToolPicker`` estiver ativo.
    /// Caso contrário, oculta a paleta e libera o foco.
    ///
    /// - Parameters:
    ///   - uiView: Instância atual do `PKCanvasView` gerenciada pela representação.
    ///   - context: Contexto do SwiftUI contendo o ``Coordinator``.
    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        let toolPicker = context.coordinator.toolPicker
        toolPicker.setVisible(showToolPicker, forFirstResponder: uiView)

        if showToolPicker {
            uiView.becomeFirstResponder()
        } else {
            uiView.resignFirstResponder()
        }
    }

    /// Coordenador auxiliar que retém o `PKToolPicker` vinculado ao ``CanvasView``.
    final class Coordinator {
        /// Seletor nativo de ferramentas de desenho do PencilKit.
        let toolPicker = PKToolPicker() 
    }
}
