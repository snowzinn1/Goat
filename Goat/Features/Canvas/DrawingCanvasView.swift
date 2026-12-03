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
    @State private var squarePosition: CGPoint = CGPoint(x: 100, y: 100) // posiçao inicial do quadrado

    var body: some View {
        ZStack{
            Color.background.ignoresSafeArea()
            VStack(spacing: 12) {
                Image(.court)
                    .resizable()
                    .scaledToFit()
                    .overlay {
                        CanvasView(canvasView: $canvasView, showToolPicker: showToolPicker)
                    }
                    .clipped()
                RoundedRectangle(cornerRadius: 10)
                    .position(squarePosition)
                    .frame(width: 100, height: 100)
                    .gesture(
                        DragGesture()
                            .onChanged{ value in
                                squarePosition = value.location
                            }
                    )
                
                Spacer()
            }
        }
    }
}

