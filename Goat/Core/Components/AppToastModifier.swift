//
//  AppToastModifier.swift
//  Goat
//
//  Created by Andre on 09/12/26.
//

import SwiftUI
import SimpleToast

/// Modificador reutilizável baseado em `SimpleToast` para exibir notificações de confirmação na interface.
struct AppToastModifier: ViewModifier {
    @Binding var message: String?

    private let toastOptions = SimpleToastOptions(
        alignment: .top,
        hideAfter: 3,
        animation: .easeInOut,
        modifierType: .slide,
        dismissOnTap: true
    )

    private var isPresented: Binding<Bool> {
        Binding(
            get: { message != nil },
            set: { newValue in
                if !newValue {
                    message = nil
                }
            }
        )
    }

    func body(content: Content) -> some View {
        content
            .simpleToast(isPresented: isPresented, options: toastOptions) {
                if let message {
                    HStack(spacing: 10) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.white)
                            .font(.body)

                        Text(message)
                            .font(FontesApp.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(.white)
                            .lineLimit(2)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(Color.action)
                    .clipShape(Capsule())
                    .shadow(color: .black.opacity(0.15), radius: 8, y: 4)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
            }
    }
}

extension View {
    /// Exibe um toast estilizado com `SimpleToast` sempre que `message` for diferente de `nil`.
    func appToast(message: Binding<String?>) -> some View {
        modifier(AppToastModifier(message: message))
    }
}
