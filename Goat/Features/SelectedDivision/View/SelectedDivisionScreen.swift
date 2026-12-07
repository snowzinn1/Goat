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
    
    var body: some View {
        
        ZStack{
            Color(.background)
            
            //container principal
            VStack{
                VStack{
                    BannerTeam(team: team)
                    HStack (alignment: .center){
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
                    .padding()
                }
                
                HStack(spacing: 12) {
                    Text("Atletas")
                        .font(isIPadLayout ? FontesApp.title2 : FontesApp.title3)
                        .foregroundStyle(.textPrimary)
                    
                    Spacer()
                    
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
                    
                    // Botão de Adicionar Atleta
//                    ComponentButton(textButton: "Adicionar atleta") {
//                        mostrarAddAthleteSheet = true
//                    }
//                    .frame(
//                        width: isIPadLayout ? 200 : 150,
//                        height: isIPadLayout ? 42 : 36
//                    )
                }
                .padding(.horizontal, isIPadLayout ? 32 : 16)
                
                // 3. Lista de Atletas Filtrados e Ordenados
                ScrollView {
                    LazyVStack(spacing: 0) {
                        let atletasExibidos = viewModel.atletasFiltradosEOrdenados(de: athletes, para: division)
                        
                        ForEach(atletasExibidos) { atleta in
                            AthleteCard(athlete: atleta)
                            
                            Divider()
                                .padding(.horizontal, isIPadLayout ? 32 : 16)
                        }
                    }
                }
            }
        }
    }
}
