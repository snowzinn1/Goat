//
//  TeamsScreen.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 27/11/26.
//

import SwiftUI
import SwiftData

struct TeamsScreen: View {
    // Detecta o tamanho da tela (iPad = .regular, iPhone = .compact)
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    // Busca automaticamente os times salvos no SwiftData em ordem alfabética
    @Query(sort: \Team.teamName) private var teams: [Team]
    
    // Define a grade: 4 colunas no iPad, 2 colunas no iPhone
    private var columns: [GridItem] {
        let count = (horizontalSizeClass == .regular) ? 4 : 2
        return Array(repeating: GridItem(.flexible(), spacing: 16), count: count)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Cor de fundo da tela vinda dos Assets
                Color("ScreenBackground")
                    .ignoresSafeArea()
                
                // Verifica se já existem times cadastrados
                if teams.isEmpty {
                    ContentUnavailableView(
                        "Nenhum time cadastrado",
                        systemImage: "sportscourt",
                        description: Text("Adicione um time para começar a gerenciar suas divisões e atletas.")
                    )
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(teams) { team in
                                // Puxa o seu componente CardTime para cada item
                                CardTime(team: team)
                            }
                        }
                        .padding(horizontalSizeClass == .regular ? 24 : 16)
                    }
                }
            }
            .navigationTitle("Times")
        }
    }
}


//#Preview {
//    let config = ModelConfiguration(isStoredInMemoryOnly: true)
//    let container = try! ModelContainer(
//        for: Team.self, Division.self,
//        configurations: config
//    )
//    let context = container.mainContext
//
//    let emptyDivisions: [Division] = []
//
//    let kapiva = Team(
//        teamName: "Kapiva Basquete",
//        teamCategory: Category.male,
//        teamDivision: emptyDivisions
//    )
//    let blackBird = Team(
//        teamName: "BlackBird",
//        teamCategory: Category.female,
//        teamDivision: emptyDivisions
//    )
//    let aurora = Team(
//        teamName: "Aurora FC",
//        teamCategory: Category.female,
//        teamDivision: emptyDivisions
//    )
//
//    context.insert(kapiva)
//    context.insert(blackBird)
//    context.insert(aurora)
//
//    return TeamsScreen()
//        .modelContainer(container)
//}

