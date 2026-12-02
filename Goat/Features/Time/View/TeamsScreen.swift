//
//  TeamsScreen.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 27/11/26.
//

import SwiftUI
import SwiftData

struct TeamsScreen: View {
    
    //responsividade
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    @Query private var teams: [Team]
    @State private var ordemSelecionada: TipoOrdenacao = .dataCriacao
    
    //opções de ordenação no menu
    enum TipoOrdenacao {
        case dataCriacao
        case alfabetica
    }
    
    var timesOrdenados: [Team] {
        switch ordemSelecionada {
        case .dataCriacao:
            return teams.sorted { $0.dataCriacao < $1.dataCriacao }
        case .alfabetica:
            return teams.sorted { $0.teamName < $1.teamName }
        }
    }
    
    //grid da tela
    private var columns: [GridItem] {
        GridScreen.gridScreen(
            colunasIPad: 4,
            colunasIPhone: 2,
            espacamento: 24,
            horizontalSizeClass: horizontalSizeClass
        )
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.background)
                    .ignoresSafeArea()
                
                if teams.isEmpty {
                    ContentUnavailableView(
                        "Nenhum time cadastrado",
                        systemImage: "sportscourt",
                        description: Text("Adicione um time para começar.")
                    )
                } else {
                    ScrollView {
                        // 4. Usamos a nossa lista "timesOrdenados" em vez direto do "@Query"
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(timesOrdenados) { team in
                                TeamCard(team: team)
                            }
                        }
                        .padding(horizontalSizeClass == .regular ? 24 : 16)
                    }
                }
            }
            .navigationTitle("Times")
            // 5. Adicionamos um Menu na barra superior para o usuário alternar
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Button("Mais recentes (Criação)", systemImage: "clock") {
                            ordemSelecionada = .dataCriacao
                        }
                        Button("Ordem Alfabética", systemImage: "textformat.abc") {
                            ordemSelecionada = .alfabetica
                        }
                    } label: {
                        Image(systemName: "arrow.up.arrow.down")
                    }
                }
            }
        }
    }
}


