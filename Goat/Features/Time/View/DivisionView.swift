//
//  DivisionView.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI

struct DivisionView : View {
    let team: Team
    
    @State private var sheetOpen = false
    @State private var viewModel = DivisionViewModel()

    var body: some View {
        VStack{
            BannerTeam(team: team)
                .frame(maxWidth: .infinity)
            HStack{
                Spacer()
                ComponentButton(
                    textButton: "Adicionar divisão",
                    action: {sheetOpen.toggle()},
                    iconeButton: "plus",
                    buttonColor: .action
                )
                .frame(width: 240)
                .padding(.trailing, 32)
            }
            
            statusPicker
            
        }
        .sheet(isPresented: $sheetOpen) {
            SheetDivision(team:team)
        }
    }
    
    private var statusPicker: some View {
        Picker("Categoria", selection: $viewModel.selectedStatus) {
            ForEach(CategoryName.allCases, id: \.self) { category in
                Text(category.rawValue).tag(category)
            }
        }
        .pickerStyle(.segmented)
        .frame(width: 320)
    }
}
    
//        CardMatchNotExist(
//            cardTitle: "Nenhuma divisão Criada",
//            cardDescription: "As divisões criadas aparecerão aqui. Crie sua divisão",
//            cardButtonName: "Adicionar Divisão"
//            action: {
//                sheetOpen = true
//            }
//        )
    



#Preview {
    DivisionView(team: PreviewData.team)
}
