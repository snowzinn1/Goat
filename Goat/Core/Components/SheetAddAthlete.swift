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
    
    @State private var athletePhoto: Data?
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var athleteName = ""
    @State private var birthDate = Date()
    @State private var height = ""
    @State private var shirtNumber = "0"
    @State private var athletePosition: Positions?
    
    private var canSave: Bool {
        !athleteName.trimmingCharacters(in: .whitespaces).isEmpty &&
        athletePosition != nil
    }
    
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
                                if let athletePhoto,
                                   let image = UIImage(data: athletePhoto) {
                                    Image(uiImage: image)
                                        .resizable()
                                        .scaledToFill()
                                } else {
                                    Image(systemName: "camera.fill")
                                        .font(.title2)
                                        .foregroundStyle(.black)
                                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                                        .background(Color(.systemGray6))
                                }
                            }
                            .frame(width: 90, height: 90)
                            .clipShape(Circle())
                        }
                        
                        Text("Selecionar foto do atleta")
                            .font(.subheadline)
                            .foregroundStyle(.action)
                    }
                    
                    field("Nome do atleta") {
                        TextField("Nome do atleta", text: $athleteName)
                            .inputBox()
                    }
                    
                    HStack(spacing: 20) {
                        
                        field("Data de nascimento") {
                            DatePicker(
                                "Data de nascimento",
                                selection: $birthDate,
                                displayedComponents: .date
                            )
                            .labelsHidden()
                            .inputBox()
                        }
                        
                        field("Altura") {
                            TextField("Não informada", text: $height)
                                .keyboardType(.decimalPad)
                                .inputBox()
                        }
                    }
                    
                    field("Número da camisa") {
                        TextField("0", text: $shirtNumber)
                            .keyboardType(.numberPad)
                            .inputBox()
                    }
                    
                    field("Posição") {
                        Picker("Posição", selection: $athletePosition) {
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
                }
                .padding(24)
                .frame(maxWidth: 850, alignment: .leading)
                .frame(maxWidth: .infinity, alignment: .center)
            }
            .navigationTitle("Criar atleta")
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
        .task(id: selectedPhoto) {
            guard let selectedPhoto else { return }
            
            athletePhoto = try? await selectedPhoto.loadTransferable(type: Data.self)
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
    
    private func save() {
        guard let athletePosition,
              let athleteHeight = Double(
                height.replacingOccurrences(of: ",", with: ".")
              ),
              let number = Int(shirtNumber) else {
            return
        }
        let age = Calendar.current.dateComponents(
            [.year],
            from: birthDate,
            to: Date()
        ).year ?? 0
        let athlete = Athlete(
            athletePhoto: athletePhoto,
            athleteName: athleteName,
            age: age,
            height: athleteHeight,
            shirtNumber: number,
            athletePosition: athletePosition
        )
        modelContext.insert(athlete)
        dismiss()
    }
}


private extension View {
    func inputBox() -> some View {
        self
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.systemGray6))
            .clipShape(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
            )
    }
}
