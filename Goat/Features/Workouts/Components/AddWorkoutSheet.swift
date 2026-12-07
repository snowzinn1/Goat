//
//  AddWorkoutSheet.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 01/12/26.
//

import SwiftUI
import SwiftData

/// Formulário modal (`sheet`) para agendamento de uma nova sessão de treino (``Workouts``).
///
/// Permite escolher um ``Team`` (associando automaticamente sua primeira ``Division`` disponível)
/// e definir data e horário, inserindo o treino com status ``Status/future`` no `ModelContext`.
struct AddWorkoutSheet: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Query private var teams: [Team]

    @State private var selectedTeam: Team?
    @State private var date = Date()

    private var division: Division? {
        selectedTeam?.teamDivision.first
    }

    private var canSave: Bool {
        selectedTeam != nil && division != nil
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    field("Nome do time") {
                        Picker("Selecione", selection: $selectedTeam) {
                            Text("Selecione").tag(Team?.none)
                            ForEach(teams) { team in
                                Text(team.teamName).tag(Team?.some(team))
                            }
                        }
                        .pickerStyle(.menu)
                        .labelsHidden()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .inputBox()
                    }

                    field("Data e horário") {
                        HStack {
                            DatePicker("Data", selection: $date, displayedComponents: .date)
                            DatePicker("Horário", selection: $date, displayedComponents: .hourAndMinute)
                        }
                        .labelsHidden()
                    }
                }
                .padding(24)
            }
            .navigationTitle("Adicionar treino")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        save()
                    } label: {
                        Image(systemName: "checkmark")
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.circle)
                    .tint(.action)
                    .disabled(!canSave)
                }
            }
        }
    }

    private func field<Content: View>(
        _ title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(FontesApp.caption)
                .foregroundStyle(.secondary)
            content()
        }
    }

    private func save() {
        guard let team = selectedTeam, let division else { return }

        let workout = Workouts(
            team: team,
            date: date,
            division: division,
            status: .future
        )
        modelContext.insert(workout)
        dismiss()
    }
}

private extension View {
    func inputBox() -> some View {
        self
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.secondary.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

#Preview {
    AddWorkoutSheet()
        .modelContainer(previewContainer)
}
