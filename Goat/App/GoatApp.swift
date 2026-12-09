//
//  GoatApp.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//

import SwiftUI
import SwiftData
import TipKit

/// Ponto de entrada principal da aplicação Goat.
@main
struct MyApp: App {
    // Controla se a splash está na tela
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
                if showSplash {
                    SplashView {
                        withAnimation(.easeOut(duration: 0.4)) {
                            showSplash = false
                        }
                    }
                    .transition(.opacity)
                } else {
                    ContentView()
                        .tipImageStyle(.primary)
                        .transition(.opacity)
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
