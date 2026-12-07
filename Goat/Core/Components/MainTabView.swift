//
//  components.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 27/11/26.
//

import SwiftData
import SwiftUI

enum AppTab: Hashable {
    case teams, workouts, matches, athlete
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .teams

    var body: some View {
        TabView {
            Tab {
                TeamsScreen()
            } label: {
                Text("Times")
            }

            Tab {
                Partida()
            } label: {
                Text("Partidas")
            }

            Tab {
                AthleteView()
            } label: {
                Text("Atletas")
            }

            Tab {
                DrawingCanvasView()
            } label: {
                Text("Quadro")
            }
        }
    }
}

#Preview {
    MainTabView()
        .modelContainer(previewContainer)
}
