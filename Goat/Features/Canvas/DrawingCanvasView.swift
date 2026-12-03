//
//  DrawingCanvasView.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import PencilKit
import SwiftUI

struct DrawingCanvasView: View {
    @State private var canvasView = PKCanvasView()
    @State private var showToolPicker = true
    @State private var tokenOffsets: [Positions: CGSize] = [:]

    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            VStack(spacing: 12) {
                Image(.court)
                    .resizable()
                    .scaledToFit()
                    .overlay {
                        CanvasView(canvasView: $canvasView, showToolPicker: showToolPicker)
                    }
                    .clipped()
                HStack {
                    ForEach(Positions.allCases, id: \.self) { position in
                        PositionToken(
                            position: position.rawValue,
                            offset: binding(for: position)
                        )
                    }
                }
                .zIndex(1)
                Spacer()
            }
        }
    }

    private func binding(for position: Positions) -> Binding<CGSize> {
        Binding(
            get: { tokenOffsets[position, default: .zero] },
            set: { tokenOffsets[position] = $0 }
        )
    }
}

