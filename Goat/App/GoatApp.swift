import Foundation
import SwiftData
import SwiftUI

/// Ponto de entrada principal da aplicação Goat.

/// Ponto de entrada principal da aplicação Goat.

@main
struct MyApp: App {

    var body: some Scene {
        WindowGroup {
            ContentView()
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

