//
//  CanvasViewModel.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import Foundation
import Observation
import SwiftUI

struct CourtToken: Identifiable {
    let id = UUID()
    let position: Positions
}

@Observable
final class CanvasViewModel {
    var tokens: [CourtToken] = []
    var isDeleting = false
    var isTrashOpen = false
    var isTrashBouncing = false
    var tokensContainerOrigin: CGPoint = .zero
    var trashButtonCenter: CGPoint = .zero

    var trashMouthLocation: CGPoint {
        CGPoint(
            x: trashButtonCenter.x - tokensContainerOrigin.x - 2,
            y: trashButtonCenter.y - tokensContainerOrigin.y - 6
        )
    }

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

    func addToken(_ position: Positions) {
        guard !isDeleting else { return }
        tokens.append(CourtToken(position: position))
    }

    func setTrashOpen(_ open: Bool) {
        guard !isDeleting else { return }
        withAnimation(.spring(response: 0.24, dampingFraction: 0.65)) {
            isTrashOpen = open
        }
    }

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
