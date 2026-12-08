import Foundation
import TipKit
import SwiftData
import SwiftUI



/// Ponto de entrada principal da aplicação Goat.
@main
struct MyApp: App {
    /// Controla se a splash ainda está na tela
    @State private var showSplash = true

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

