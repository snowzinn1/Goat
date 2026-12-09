//
//  SheetDivision.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI
import SwiftData

/// Formulário modal (`sheet`) para adicionar uma nova ``Division`` a um ``Team`` existente.
///
/// Utiliza seletores ``CustomPicker`` para escolha da faixa etária (``DivisionsName``) e da
/// categoria (``CategoryName``), persistindo a divisão por meio de ``SheetDivisionViewModel``.
struct SheetDivision: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    /// Time ao qual a nova divisão será adicionada.
    let team: Team
    
    @State private var viewModel = SheetDivisionViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Divisão")
                            .font(FontesApp.footnote)
                            .foregroundStyle(Color.textSecondary)

                        CustomPicker(
                            title: "Selecione uma divisão",
                            options: DivisionsName.allCases,
                            selection: $viewModel.division
                        )
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Categoria")
                            .font(FontesApp.footnote)
                            .foregroundStyle(Color.textSecondary)

                        CustomPicker(
                            title: "Selecione uma categoria",
                            options: CategoryName.allCases,
                            selection: $viewModel.category
                        )
                    }
                }
                .padding(24)
                .frame(maxWidth: 850, alignment: .leading)
                .frame(maxWidth: .infinity, alignment: .center)
            }
            .navigationTitle("Adicionar divisão")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundStyle(.primary)
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        if viewModel.save(context: modelContext, team: team) {
                            dismiss()
                        }
                    } label: {
                        Image(systemName: "checkmark")
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.circle)
                    .tint(.action)
                    .disabled(!viewModel.canSave)
                }
            }
        }
        .presentationBackground(Color.background)
        }
    }

#Preview {
SheetDivision(team: PreviewData.team)
}
