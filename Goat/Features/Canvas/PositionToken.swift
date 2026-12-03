//
//  PositionToken.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import SwiftUI

struct PositionToken: View {
    let canvasViewModel = CanvasViewModel()
    var position: String
    @State var tokenLocation: CGPoint = CGPoint(x: 150, y: 0)
    var isDeleting: Bool = false
    var trashLocation: CGPoint = .zero
    var onHoverTrashChanged: (Bool) -> Void = { _ in }
    var onDelete: () -> Void = {}

    @State private var isHoveringTrash = false
    @State private var isDeletingSelf = false

    private let trashProximityRadius: CGFloat = 80

    private var isBeingDeleted: Bool {
        isDeleting || isDeletingSelf
    }

    private func isNearTrash(_ point: CGPoint) -> Bool {
        hypot(point.x - trashLocation.x, point.y - trashLocation.y) <= trashProximityRadius
    }

    var body: some View {
        Text("\(canvasViewModel.definePositionAbreviation(to: position).uppercased())")
            .padding()
            .font(FontesApp.largeTitle)
            .foregroundStyle(Color.white)
            .background(Color.black)
            .clipShape(Circle())
            .scaleEffect(isBeingDeleted ? 0.1 : (isHoveringTrash ? 0.8 : 1.0))
            .rotationEffect(.degrees(isBeingDeleted ? 180 : 0))
            .opacity(isBeingDeleted ? 0.15 : 1.0)
            .position(isBeingDeleted ? trashLocation : tokenLocation)
            .allowsHitTesting(!isBeingDeleted)
            .gesture(
                DragGesture()
                    .onChanged { value in
                        tokenLocation = value.location

                        let nearTrash = isNearTrash(value.location)
                        if nearTrash != isHoveringTrash {
                            withAnimation(.spring(response: 0.22, dampingFraction: 0.65)) {
                                isHoveringTrash = nearTrash
                            }
                            onHoverTrashChanged(nearTrash)
                        }
                    }
                    .onEnded { value in
                        if isNearTrash(value.location) {
                            isHoveringTrash = false
                            withAnimation(.easeIn(duration: 0.22), completionCriteria: .logicallyComplete) {
                                isDeletingSelf = true
                            } completion: {
                                onDelete()
                            }
                            return
                        }

                        if isHoveringTrash {
                            isHoveringTrash = false
                            onHoverTrashChanged(false)
                        }

                        if tokenLocation.y < -600 {
                            tokenLocation.y += 150
                        }
                        if tokenLocation.y > -40 {
                            tokenLocation.y -= 150
                        }
                    }
            )
    }
}
