//
//  Atleta.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 27/11/26.
//

import SwiftUI
import SwiftData

/// Tela principal de gerenciamento e análise estatística de atletas de um time.
///
/// Permite selecionar uma equipe via ``SelectTeamButton``, filtrar atletas por divisão,
/// alternar critérios de ordenação estatística/alfabética, consultar a tabela de médias
/// (``TableAthlete``) e cadastrar novos jogadores por meio de ``SheetAddAthlete``.
struct AthleteView: View {
    
    @Query private var teams: [Team]
    /// ViewModel responsável pelos filtros e critérios de ordenação ativos na tela.
    @State private var viewModel: AthleteViewModel
    /// Controla a exibição do modal de adição de atleta.
    @State private var isShowingAddSheet = false
    
    /// Cria a tela de atletas, opcionalmente iniciando com um time pré-selecionado.
    ///
    /// - Parameter initialTeam: Time inicial selecionado. O padrão é `nil`.
    init(initialTeam: Team? = nil) {
        _viewModel = State(initialValue: AthleteViewModel(selectedTeam: initialTeam))
    }
    
    private var selectedTeamBinding: Binding<Team?> {
        Binding(
            get: { viewModel.selectedTeam },
            set: { viewModel.selectTeam($0) }
        )
    }
    
    var body: some View {
        ZStack {
            Color(.background)
                .ignoresSafeArea()
            VStack(spacing: 20) {
                
                if let selectedTeam = viewModel.selectedTeam {
                    
                    BannerTeam(team: selectedTeam)
                        .frame(maxWidth: .infinity)
                       
                    
                    HStack {
                        SelectTeamButton(teams: teams, selectedTeam: selectedTeamBinding)
                            .frame(width: 357)
                        
                        Spacer()
                        
                        filterSection(selectedTeam: selectedTeam)
                        
                        ComponentButton(
                            textButton: "Adicionar atleta",
                            action: { isShowingAddSheet = true },
                            iconeButton: "plus")
                            .frame(width: 200)
                    }
                    .padding(.horizontal, 20)
                    
                    TableAthlete(team: selectedTeam, selectedDivision: viewModel.selectedDivision, sortMetrics: viewModel.sortMetrics, sortOrder: viewModel.sortOrder, sortNameAthlete: viewModel.sortNameAthlete)
                        .padding(.horizontal, 20)
                    
                    Spacer()
                    
                } else {
                    emptyCard
                }
            }
        }
        .sheet(isPresented: $isShowingAddSheet) {
            if let team = viewModel.selectedTeam {
                SheetAddAthlete(team: team)
            }
        }
    }
    
    private func filterSection(selectedTeam: Team) -> some View {
        Menu {
            
            Section("Ordenar por") {
                
                Menu {
                    ForEach(AthleteViewModel.SortMetrics.allCases) { metric in
                        Button {
                            viewModel.sortMetrics = metric
                        } label: {
                            if viewModel.sortMetrics == metric {
                                Label(metric.rawValue, systemImage: "checkmark")
                            } else {
                                Text(metric.rawValue)
                            }
                        }
                    }
                } label: {
                    Label("Métrica", systemImage: "chart.bar")
                }
                
                Menu {
                    ForEach(AthleteViewModel.SortNameAthlete.allCases) { order in
                        Button {
                            viewModel.sortNameAthlete = order
                        } label: {
                            if viewModel.sortNameAthlete == order {
                                Label(order.rawValue, systemImage: "checkmark")
                            } else {
                                Text(order.rawValue)
                            }
                        }
                    }
                } label: {
                    Label("Ordem alfabética", systemImage: "textformat.abc")
                }
                
                Menu {
                    ForEach(AthleteViewModel.SortOrder.allCases) { order in
                        Button {
                            viewModel.sortOrder = order
                        } label: {
                            if viewModel.sortOrder == order {
                                Label(order.rawValue, systemImage: "checkmark")
                            } else {
                                Text(order.rawValue)
                            }
                        }
                    }
                } label: {
                    Label("Direção", systemImage: "arrow.up.arrow.down")
                }
            }
            
            Section("Filtrar por") {
                
                Menu {
                    Button {
                        viewModel.selectedDivision = nil
                    } label: {
                        if viewModel.selectedDivision == nil {
                            Label("Todas as divisões", systemImage: "checkmark")
                        } else {
                            Text("Todas as divisões")
                        }
                    }
                    
                    ForEach(selectedTeam.teamDivision) { division in
                        Button {
                            viewModel.selectedDivision = division
                        } label: {
                            if viewModel.selectedDivision?.id == division.id {
                                Label(division.name.rawValue, systemImage: "checkmark")
                            } else {
                                Text(division.name.rawValue)
                            }
                        }
                    }
                } label: {
                    Label(viewModel.selectedDivision?.name.rawValue ?? "Divisão", systemImage: "person.3")
                }
            }
            
        } label: {
            Image(systemName: "line.3.horizontal.decrease")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.textPrimary)
                .frame(width: 40, height: 40)
                .background(.surface)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
    
    private var emptyCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "basketball.fill")
                .font(.system(size: 28))
            
            Text("Nenhum time selecionado")
                .font(FontesApp.title1)
            
            Text("Selecione um time no campo abaixo para aparecer os dados dos atletas.")
                .font(FontesApp.callout)
                .foregroundStyle(.textPrimary)
            
            SelectTeamButton(teams: teams, selectedTeam: selectedTeamBinding)
        }
        .padding(24)
        .frame(width: 560)
        .background(.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

#Preview {
    AthleteView(initialTeam: PreviewData.team)
        .modelContainer(previewContainer)
}
