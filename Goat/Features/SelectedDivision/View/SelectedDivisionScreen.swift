//
//  SelectedDivionScreen.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 07/12/26.
//

import SwiftUI
import SwiftData

/// Tela de detalhes de uma divisão específica de um time, listando os atletas vinculados.
///
/// Exibe o cabeçalho ``BannerTeam`` com nome e categoria da ``Division``, menu de ordenação
/// por número de camisa ou ordem alfabética (gerenciado por ``SelectedDivisionViewModel``)
/// e a lista de cartões ``AthleteCard``.
struct SelectedDivisionScreen: View {
    
    /// Time ao qual a divisão selecionada pertence.
    let team: Team
    /// Divisão cujos atletas serão filtrados e exibidos na tela.
    let division: Division
    
    //puxando o bd
    @Query private var athletes: [Athlete]
    
    //chamando a ViewModel
    @State private var viewModel = SelectedDivisionViewModel()
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    private var isIPadLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    private var atletasExibidos: [Athlete] {
        viewModel.atletasFiltradosEOrdenados(de: athletes, para: division)
    }
    
    @State private var mostrarAddAthleteSheet = false
    
    private var athleteServices = AthleteServices()
    
    @Environment(\.modelContext) private var context
    
    @State private var athleteToEdit: Athlete?
    var body: some View {
        ZStack {
            Color(.background)
                .ignoresSafeArea()
            
            //container principal
            VStack {
                
                VStack {
                    
                    BannerTeam(team: team)
                    
                    HStack(alignment: .center) {
                        Text(division.name.rawValue)
                            .font(isIPadLayout ? FontesApp.callout : FontesApp.subheadline)
                            .foregroundStyle(.textSecondary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.85)
                        
                        Text("•")
                            .font(FontesApp.title2)
                            .foregroundStyle(.secondary)
                        
                        Text(division.category.rawValue)
                            .font(isIPadLayout ? FontesApp.callout : FontesApp.subheadline)
                            .foregroundStyle(.textSecondary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.85)
                    }
                }
                
                HStack(spacing: 12) {
                    Text("Atletas")
                        .font(isIPadLayout ? FontesApp.title2 : FontesApp.title3)
                        .foregroundStyle(.textPrimary)

                    Spacer()

                    if !atletasExibidos.isEmpty {
                        // Menu de Ordenação adaptado para Atletas
                        Menu {
                            Menu("Número da camisa") {
                                Button(action: { viewModel.ordemSelecionada = .camisaMenor }) {
                                    Label("Menor número", systemImage: viewModel.ordemSelecionada == .camisaMenor ? "checkmark" : "")
                                }
                                Button(action: { viewModel.ordemSelecionada = .camisaMaior }) {
                                    Label("Maior número", systemImage: viewModel.ordemSelecionada == .camisaMaior ? "checkmark" : "")
                                }
                            }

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
                        .accessibilityLabel("Ordenar atletas")

                        ComponentButton(textButton: "Adicionar atleta") {
                            mostrarAddAthleteSheet = true
                        }
                        .frame(
                            width: isIPadLayout ? 200 : 150,
                            height: isIPadLayout ? 42 : 36
                        )
                    }
                }
                .padding(.horizontal, isIPadLayout ? 32 : 16)
                
                if atletasExibidos.isEmpty {
                    Spacer()
                    
                    CardMatchNotExist(
                        cardTitle: "Nenhum atleta cadastrado",
                        cardDescription: "Os atletas cadastrados nesta divisão aparecerão aqui.",
                        cardButtonName: "Adicionar atleta",
                        action: {
                            mostrarAddAthleteSheet = true
                        }
                    )
                    
                    Spacer()
                    
                } else {
                    List {
                        ForEach(atletasExibidos) { atleta in
                            VStack(alignment: .leading, spacing: 10) {
                                AthleteCard(athlete: atleta)
                                Divider()
                            }
                            .listRowInsets(EdgeInsets(top: 0, leading: isIPadLayout ? 32 : 16, bottom: 0, trailing: isIPadLayout ? 32 : 16))
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive) {
                                    withAnimation {
                                        athleteServices.deleteAthlete(of: atleta, context: context)
                                    }
                                } label: {
                                    Label("Excluir", systemImage: "trash")
                                }

                                Button {
                                    athleteToEdit = atleta
                                } label: {
                                    Label("Editar", systemImage: "pencil")
                                }
                                .tint(.orange)
                            }
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
            .sheet(item: $athleteToEdit) { athlete in
                SheetAddAthlete(
                    team: team,
                    athleteEditing: athlete
                )
            }
            .sheet(isPresented: $mostrarAddAthleteSheet) {
                SheetAddAthlete(
                    team: team,
                    preselectedDivision: division
                )
            }
        }
    }
}

#Preview {
    NavigationStack {
        SelectedDivisionScreen(
            team: PreviewData.team,
            division: PreviewData.team.teamDivision.first ?? Division(name: .sub12, category: .male)
        )
    }
    .modelContainer(previewContainer)
}
