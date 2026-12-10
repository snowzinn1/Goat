import PencilKit
import SwiftUI

/// Barra de desenho do iPhone. Atua apenas nos traços, sem alterar as peças da quadra.
struct CanvasToolbar: View {
    /// Superfície que recebe as ferramentas e mantém o histórico de desenho.
    let canvas: PKCanvasView

    @State private var erasing = false
    @State private var color: Color = .yellow
    @State private var width: CGFloat = 6

    var body: some View {
        HStack(spacing: 4) {
            toolButton("Caneta", icon: "pencil.tip", isEraser: false)
            toolButton("Borracha", icon: "eraser.fill", isEraser: true)

            ColorPicker("Cor da caneta", selection: $color, supportsOpacity: false)
                .labelsHidden()
                .frame(width: 44, height: 44)
                .onChange(of: color) { selectPen() }

            Menu {
                Picker("Espessura da caneta", selection: $width) {
                    Text("Fina").tag(CGFloat(2))
                    Text("Média").tag(CGFloat(6))
                    Text("Grossa").tag(CGFloat(12))
                }
            } label: {
                VStack(spacing: 4) {
                    Capsule().frame(width: 24, height: width)
                    Image(systemName: "chevron.down").font(.caption2)
                }
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
            }
            .accessibilityLabel("Espessura da caneta")
            .accessibilityValue("\(Int(width)) pontos")
            .onChange(of: width) { selectPen() }

            Divider().frame(height: 24)

            Button {
                canvas.undoManager?.undo()
            } label: {
                Label("Desfazer", systemImage: "arrow.uturn.backward")
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            Button {
                canvas.undoManager?.redo()
            } label: {
                Label("Refazer", systemImage: "arrow.uturn.forward")
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
        }
        .labelStyle(.iconOnly)
        .buttonStyle(.plain)
        .font(.title3)
        .foregroundStyle(Color.textPrimary)
        .padding(6)
        .glassEffect(.regular, in: .capsule)
        .onAppear { applyTool() }
    }

    private func toolButton(_ title: LocalizedStringKey, icon: String, isEraser: Bool) -> some View {
        let selected = erasing == isEraser
        return Button {
            erasing = isEraser
            applyTool()
        } label: {
            Label(title, systemImage: icon)
                .frame(width: 44, height: 44)
                .foregroundStyle(selected ? Color.white : Color.textPrimary)
                .background(selected ? Color.action : Color.clear, in: Circle())
                .contentShape(Circle())
        }
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    private func selectPen() {
        erasing = false
        applyTool()
    }

    private func applyTool() {
        if erasing {
            canvas.tool = PKEraserTool(.vector)
        } else {
            canvas.tool = PKInkingTool(.pen, color: UIColor(color), width: width)
        }
    }
}
