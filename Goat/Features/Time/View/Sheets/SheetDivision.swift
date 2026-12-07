//
//  SheetDivision.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI
import SwiftData

struct SheetDivision: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    let team: Team
    
    @State private var viewModel = SheetDivisionViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 8) {
                
                Text("Divisão")
                    .font(FontesApp.footnote)
                    .foregroundStyle(Color.textSecondary)
                
                CustomPicker(
                    title: "Selecione uma divisão",
                    options: DivisionsName.allCases,
                    selection: $viewModel.division
                )
                
                Text("Categoria")
                    .font(FontesApp.footnote)
                    .foregroundStyle(Color.textSecondary)
                
                CustomPicker(
                    title: "Selecione uma categoria",
                    options: CategoryName.allCases,
                    selection: $viewModel.category
                )
                
                Spacer()
                
                
                .disabled(!viewModel.canSave)
            }
            .padding()
            .navigationTitle("Adicionar divisão")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
SheetDivision(team: PreviewData.team)
}
