//
//  DrawingCanvasView.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import PencilKit
import SwiftUI

struct DrawingCanvasView: View {
    @State private var viewModel = CanvasViewModel()
    @State private var canvasView = PKCanvasView()
    @State private var showToolPicker = true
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
