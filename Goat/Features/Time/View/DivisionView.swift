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
    @Environment(\.modelContext) private var context
    @State private var sheetOpen = false
    @State private var viewModel = DivisionViewModel()
    @State private var divisionToDelete: Division? = nil
    @State private var openAlert = false
    @State private var toastMessage: String?
    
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
    
    private var divisionServices = DivisionServices()
    
    var body: some View {
        ZStack {
            Color(.background)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                BannerTeam(team: team)
                    .frame(maxWidth: .infinity)
                    .padding(.top, isIpadLayout ? 32 : 20)
                
//                HStack {
//                    Spacer()
//                    ComponentButton(
//                        textButton: "Adicionar divisão",
//                        action: {
//                            sheetOpen = true
//                        },
//                        iconeButton: "plus",
//                        buttonColor: .action
//                    )
//                    .frame(
//                        width: isIpadLayout ? 240 : 170,
//                        height: isIpadLayout ? 42 : 36
//                    )
//                }
//                .padding(.horizontal, isIpadLayout ? 32 : 16)
//                .padding(.top, 20)
//                .padding(.bottom, 16)
//                
//                if filteredDivisions.isEmpty {
//                    Spacer()
//                    
//                    CardMatchNotExist(
//                        cardTitle: "Nenhuma divisão criada nessa categoria",
//                        cardDescription: "As divisões criadas aparecerão aqui. Crie sua divisão.",
//                        cardButtonName: "Adicionar divisão",
//                        action: {
//                            sheetOpen = true
//                        }
//                    )
//                    
//                    Spacer()
                
                if !filteredDivisions.isEmpty {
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
                    }

                    if filteredDivisions.isEmpty {
                        Spacer()

                        CardMatchNotExist(
                            cardTitle: "Nenhuma divisão criada nessa categoria",
                            cardDescription: "Clique no botão abaixo para adicionar uma nova divisão a esse time.",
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
                                        .contextMenu{
                                            Button(role: .destructive) {
                                                divisionToDelete = division
                                                openAlert.toggle()
                                               
                                            } label: {
                                                Label("Deletar", systemImage: "trash.fill")
                                            }
                                        }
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
        .appAlert(
            "Apagar Divisão?",
            isPresented: $openAlert,
            presenting: divisionToDelete
        ) { division in
            Button("Voltar", role: .cancel) {}
            Button("Apagar", role: .destructive) {
                withAnimation {
                    divisionServices.deleteDivision(division, from: team, in: context)
                }
                divisionToDelete = nil
            }
        } message: { partida in
            Text("Tem certeza que deseja apagar a divisão?")
        }
        .sheet(isPresented: $sheetOpen) {
            SheetDivision(team: team) { message in
                toastMessage = message
            }
        }
        .appToast(message: $toastMessage)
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
        .frame(maxWidth: isIpadLayout ? 320 : 280)
        .padding(.horizontal, 16)
    }
}

#Preview {
    NavigationStack {
        DivisionView(team: PreviewData.team)
    }
    .modelContainer(previewContainer)
}

