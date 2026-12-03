//
//  Canvas.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//
import SwiftUI
import PencilKit

struct CanvasView: UIViewRepresentable {
    @Binding var canvasView: PKCanvasView
    var showToolPicker: Bool

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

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

    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        let toolPicker = context.coordinator.toolPicker
        toolPicker.setVisible(showToolPicker, forFirstResponder: uiView)

        if showToolPicker {
            uiView.becomeFirstResponder()
        } else {
            uiView.resignFirstResponder()
        }
    }

    final class Coordinator {
        let toolPicker = PKToolPicker() // Permanece vivo na memória!
    }
}
