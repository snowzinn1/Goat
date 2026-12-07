//
//  ButtonAddAthlete.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//

import SwiftUI
import SwiftData
import PhotosUI


struct SheetAddAthlete: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    let team: Team
    
    @State private var viewModel = SheetAddAthleteViewModel()
    @State private var selectedPhoto: PhotosPickerItem?
    

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    HStack(spacing: 12) {
                        PhotosPicker(
                            selection: $selectedPhoto,
                            matching: .images
                        ) {
                            Group {
                                if let athletePhoto = viewModel.athletePhoto,
                                   let image = UIImage(data: athletePhoto) {
                                    Image(uiImage: image)
                                        .resizable()
                                        .scaledToFill()
                                } else {
                                    Image(systemName: "camera.fill")
                                        .font(.title2)
                                        .foregroundStyle(.black)
                                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                                        .background(Color.selection)
                                }
                            }
                            .frame(width: 90, height: 90)
                            .clipShape(Circle())
                        }

                        Text("Selecionar foto do atleta")
                            .font(FontesApp.callout)
                            .foregroundStyle(.action)
                    }

                    field("Nome do atleta") {
                        TextField("Nome do atleta", text: $viewModel.athleteName)
                            .inputBox()
                    }

                    HStack(spacing: 20) {

                        field("Data de nascimento") {
                            DatePicker(
                                "Data de nascimento",
                                selection: $viewModel.birthDate,
                                displayedComponents: .date
                            )
                            .labelsHidden()
                        }
                    }

                    field("Número da camisa") {
                        TextField("0", text: $viewModel.shirtNumber)
                            .keyboardType(.numberPad)
                            .inputBox()
                    }

                    field("Posição") {
                        Picker("Posição", selection: $viewModel.athletePosition) {
                            Text("Selecione uma posição")
                                .tag(Positions?.none)

                            ForEach(Positions.allCases, id: \.self) { position in
                                Text(position.rawValue)
                                    .tag(Positions?.some(position))
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(.primary)
                        .inputBox()
                    }
                    
                    field("Divisão") {
                        Picker("Divisão", selection: $viewModel.athleteDivision) {
                            Text("Selecione uma divisão")
                                .tag(Division?.none)

                            ForEach(team.teamDivision) { division in
                                Text(division.name.rawValue)
                                    .tag(Division?.some(division))
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(.primary)
                        .inputBox()
                    }
                }
                .padding(24)
                .frame(maxWidth: 850, alignment: .leading)
                .frame(maxWidth: .infinity, alignment: .center)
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
        .presentationBackground(Color.background)             // novo
        .task(id: selectedPhoto) {
            guard let selectedPhoto else { return }
            await viewModel.loadPhoto(from: selectedPhoto)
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
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private extension View {
    func inputBox() -> some View {
        self
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.separator)
            .clipShape(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
            )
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

    return (container, division)
}

#Preview {
    SheetAddAthlete(team: PreviewData.team)
        .modelContainer(previewContainer)
}
