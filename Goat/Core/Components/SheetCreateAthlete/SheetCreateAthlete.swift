//
//  SheetCreateAthlete.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//

import SwiftUI
import SwiftData


struct SheetCreateAthlete: View {

    let division: Division

    @Environment(\.dismiss) private var dismiss
    @Query private var athletes: [Athlete]

    @State private var viewModel = SheetCreateAthleteViewModel()
    @State private var isShowingCreateSheet = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    ComponentButton(
                        textButton: "Criar atleta",
                        action: { isShowingCreateSheet = true },
                        iconeButton: "plus",
                        buttonColor: .selector
                    )

                    Text("Selecionar atletas existentes")
                        .font(FontesApp.title2)

                    VStack(spacing: 16) {
                        ForEach(viewModel.availableAthletes(from: athletes)) { athlete in
                            AthleteSelectionRow(
                                athlete: athlete,
                                isSelected: viewModel.isSelected(athlete),
                                action: { viewModel.toggle(athlete) }
                            )
                        }
                    }
                }
                .padding(24)
            }
            .background(Color.background)
            .navigationTitle("Adicionar atleta")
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
                        viewModel.addSelected(from: athletes, to: division)
                        dismiss()
                    } label: {
                        Image(systemName: "checkmark")
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.circle)
                    .tint(.action)
                    .disabled(!viewModel.hasSelection)
                }
            }
        }
        .presentationBackground(Color.background)
        .sheet(isPresented: $isShowingCreateSheet) {
            SheetAddAthlete()
        }
    }
}



@MainActor
private func makePreviewData() -> (container: ModelContainer, division: Division) {
    let container = try! ModelContainer(
        for: Athlete.self, Division.self, Team.self,
        AthleteMatches.self, Matches.self, Workouts.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )

    let division = Division(name: .sub12, category: .male)
    container.mainContext.insert(division)

    let names = ["Zeca Brito", "Lucas Souza", "Armando Silva", "Carlos Silveira"]
    for (index, name) in names.enumerated() {
        let athlete = Athlete(
            athleteName: name,
            age: 15,
            height: 1.80,
            shirtNumber: index + 1,
            athletePosition: .pointGuard
        )
        container.mainContext.insert(athlete)
    }

    return (container, division)
}

#Preview("Sheet") {
    let preview = makePreviewData()

    SheetCreateAthlete(division: preview.division)
        .modelContainer(preview.container)
}

#Preview("Linha") {
    let athlete = Athlete(
        athleteName: "Zeca Brito",
        age: 15,
        height: 1.80,
        shirtNumber: 10,
        athletePosition: .center
    )

    VStack(spacing: 16) {
        AthleteSelectionRow(athlete: athlete, isSelected: true, action: {})
        AthleteSelectionRow(athlete: athlete, isSelected: false, action: {})
    }
    .padding()
}
