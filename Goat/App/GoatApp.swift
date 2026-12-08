import Foundation
import TipKit
import SwiftData
import SwiftUI



import SwiftUI
import SwiftData
import TipKit

/// Ponto de entrada principal da aplicação Goat.
@main
struct MyApp: App {
    /// Estado atual do app (ativo, inativo ou em segundo plano)
    @Environment(\.scenePhase) private var scenePhase

    /// Controla se a splash está na tela
    @State private var showSplash = true

    /// Marca que o app foi para o segundo plano
    @State private var wentToBackground = false

    init() {
        try? Tips.configure([
            .displayFrequency(.immediate),
            .datastoreLocation(.applicationDefault)
        ])
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                ContentView()

                if showSplash {
                    SplashView {
                        withAnimation(.easeOut(duration: 0.4)) {
                            showSplash = false
                        }
                    }
                    .transition(.opacity)
                    .zIndex(1)
                }
            }
            .onChange(of: scenePhase) { _, newPhase in
                if newPhase == .background {
                    wentToBackground = true
                } else if newPhase == .active && wentToBackground {
                    wentToBackground = false
                    showSplash = true
                }
            }
        }
        .modelContainer(for: [
            Athlete.self,
            AthleteMatches.self,
            Division.self,
            Matches.self,
            Team.self
        ])
    }
}

