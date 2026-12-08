//
//  DivisionView.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI
import SwiftData


/// Tela de visualização das divisões vinculadas a um ``Team`` selecionado.
///
/// Exibe o cabeçalho ``BannerTeam`` com a identificação visual da equipe no topo da tela.
struct DivisionView : View {
    /// Time cujas divisões estão sendo visualizadas.
    let team: Team
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    @State private var sheetOpen = false
    @State private var viewModel = DivisionViewModel()
    
    private var isIpadLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    private var columns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(), spacing: 16),
            count: isIpadLayout ? 4 : 2
        )
    }
    
    private var filteredDivisions: [Division] {
        team.teamDivision.filter {
            $0.category.rawValue == viewModel.selectedStatus.rawValue
        }
    }
    
    var body: some View {
        ZStack {
            Color(.background)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                BannerTeam(team: team)
                    .frame(maxWidth: .infinity)
                    .padding(.top, isIpadLayout ? 32 : 20)
                
                HStack {
                    Spacer()
                    ComponentButton(
                        textButton: "Adicionar divisão",
                        action: {
                            sheetOpen = true
                        },
                        iconeButton: "plus",
                        buttonColor: .action
                    )
                    .frame(
                        width: isIpadLayout ? 240 : 170,
                        height: isIpadLayout ? 42 : 36
                    )
                }
                .padding(.horizontal, isIpadLayout ? 32 : 16)
                .padding(.top, 20)
                .padding(.bottom, 16)
                
                if filteredDivisions.isEmpty {
                    Spacer()
                    
                    CardMatchNotExist(
                        cardTitle: "Nenhuma divisão criada nessa categoria",
                        cardDescription: "As divisões criadas aparecerão aqui. Crie sua divisão.",
                        cardButtonName: "Adicionar divisão",
                        action: {
                            sheetOpen = true
                        }
                    )
                    
                    Spacer()
                    
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(filteredDivisions) { division in
                                NavigationLink(value: division) {
                                    SubCard(division: division, nameDivision: division.name.rawValue)
                                }
                                
                                .frame(maxWidth: .infinity)
                                .frame(height: isIpadLayout ? 152 : 125)
                            }
                        }
                        .padding(.horizontal, isIpadLayout ? 32 : 16)
                        .padding(.bottom, 20)
                    }
                    .navigationDestination(for: Division.self) { division in
                        SelectedDivisionScreen(team: team, division: division)
                    }
                }
                
                Spacer(minLength: 16)
                
                statusPicker
                    .padding(.bottom, isIpadLayout ? 16 : 12)
            }
        }
        .sheet(isPresented: $sheetOpen) {
            SheetDivision(team: team)
        }
    }
    
    
    private var statusPicker: some View {
        Picker("Categoria", selection: $viewModel.selectedStatus) {
            ForEach(CategoryName.allCases, id: \.self) { category in
                Text(
                    category == .male ? "Masculino" : "Feminino"
                )
                .tag(category)
            }
        }
        .pickerStyle(.segmented)
        .frame(width: isIpadLayout ? 320 : 280)
    }
}

#Preview {
    NavigationStack {
        DivisionView(team: PreviewData.team)
    }
    .modelContainer(previewContainer)
}

