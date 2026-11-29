//
//  components.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 27/11/26.
//

import SwiftUI

enum AppTab: Hashable {
    case teams, workouts, matches, athlete
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .teams

    var body: some View {
        TabView(selection: $selectedTab) {

            Tab(value: .teams) {
                NavigationStack {
                    // TeamsView()
                }
            } label: {
                Text("Times")
            }

            Tab(value: .workouts) {
                NavigationStack {
                    // WorkoutsView()
                }
            } label: {
                Text("Treinos")
            }

            Tab(value: .matches) {
                NavigationStack {
                    // MatchesView()
                }
            } label: {
                Text("Partidas")
            }

            Tab(value: .athlete) {
                NavigationStack {
                    // AthleteView()
                }
            } label: {
                Text("Atletas")
            }
        }
    }
}
