//
//  TeamsScreen.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 27/11/26.
//

import SwiftUI
import SwiftData

/// Tela principal de exibição e gerenciamento dos times cadastrados.
///
/// Apresenta uma grade responsiva configurada por ``GridScreen`` com cartões ``TeamCard``,
/// menu de ordenação gerenciado por ``TeamsViewModel``, estado vazio informativo quando não há
/// equipes, navegação para ``DivisionView`` e abertura do modal ``AddTeamSheet``.
struct TeamsScreen: View {
    
    //responsividade
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    private var isIPadLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    //puxando o bd
    @Query private var teams: [Team]
    
    //chamando a ViewModeel
    @State private var viewModel = TeamsViewModel()
    
    //grid da tela
    private var columns: [GridItem] {
        GridScreen.gridScreen(
            colunasIPad: 4,
            colunasIPhone: 2,
            espacamento: 24,
            horizontalSizeClass: horizontalSizeClass
        )
    }
    
    @State private var mostrarAddTeamSheet = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.background)
                    .ignoresSafeArea()
                
                VStack{
                    HStack{
                        Text("Times")
                            .font(isIPadLayout ? FontesApp.largeTitle : FontesApp.title1)
                            .foregroundStyle(.textPrimary)
                        
                        Spacer()
                        
                        // botao de ordenacao chamando a logica da ViewModel
                        Menu {
                            // Submenu de data de criacao
                            Menu("Data de criação") {
                                Button(action: { viewModel.ordemSelecionada = .maisRecente }) {
                                    Label("Mais recente", systemImage: viewModel.ordemSelecionada == .maisRecente ? "checkmark" : "")
                                }
                                Button(action: { viewModel.ordemSelecionada = .maisAntiga }) {
                                    Label("Mais antiga", systemImage: viewModel.ordemSelecionada == .maisAntiga ? "checkmark" : "")
                                }
                            }
                            
                            // submenu de ordem alfabetica
                            Menu("Ordem alfabética") {
                                Button(action: { viewModel.ordemSelecionada = .alfabeticaAZ }) {
                                    Label("De A a Z", systemImage: viewModel.ordemSelecionada == .alfabeticaAZ ? "checkmark" : "")
                                }
                                Button(action: { viewModel.ordemSelecionada = .alfabeticaZA }) {
                                    Label("De Z a A", systemImage: viewModel.ordemSelecionada == .alfabeticaZA ? "checkmark" : "")
                                }
                            }
                        } label: {
                            Image(systemName: "arrow.up.arrow.down")
                                .font(isIPadLayout ? .title3 : .body)
                                .foregroundColor(.primary)
                                .frame(
                                    width: isIPadLayout ? 48 : 40,
                                    height: isIPadLayout ? 48 : 40
                                )
                                .background(.ultraThinMaterial)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                                )
                        }
                        .accessibilityLabel("Ordenar times")
                        
                        ComponentButton(textButton: "Adicionar time") {
                            mostrarAddTeamSheet = true
                        }
                        .frame(
                            width: isIPadLayout ? 200 : 150,
                            height: isIPadLayout ? 42 : 36
                        )
                    }
                    .padding(isIPadLayout ? 32 : 16)
                    
                    
                    
                    if teams.isEmpty {
                        ContentUnavailableView(
                            "Nenhum time cadastrado",
                            systemImage: "sportscourt",
                            description: Text("Adicione um time para começar.")
                        )
                    } else {
                        ScrollView {
                            LazyVGrid(columns: columns, spacing: 24) {
                                ForEach(viewModel.ordenar(teams)) { team in
                                    NavigationLink(value: team ){
                                        TeamCard(team: team)
                                    }
                                }
                            }
                            .padding(horizontalSizeClass == .regular ? 24 : 16)
                        }
                        .navigationDestination(for: Team.self){
                            team in DivisionView(team: team)
                        }
                    }
                }
            }
            .sheet(isPresented: $mostrarAddTeamSheet) {
                AddTeamSheet()
            }
        }
    }
}


#Preview {
    TeamsScreen()
        .modelContainer(previewContainer)
}


