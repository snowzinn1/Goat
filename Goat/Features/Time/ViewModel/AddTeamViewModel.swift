//
//  AddTeamViewModel.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 03/12/26.
//



import SwiftUI
import SwiftData
import PhotosUI
import Observation

@Observable
@MainActor
final class AddTeamViewModel {

    var teamName = ""
    var teamPhoto: Data?

    // Verifica se o nome do time foi preenchido
    var canSave: Bool {
        !teamName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    // Carrega a foto selecionada na galeria
    func loadPhoto(from item: PhotosPickerItem) async {
        teamPhoto = nil

        do {
            teamPhoto = try await item.loadTransferable(type: Data.self)
        } catch {
            print("Erro ao carregar foto do time: \(error)")
        }
    }

    // Cria e salva o time no SwiftData
    func save(context: ModelContext) -> Bool {

        guard canSave else {
            return false
        }

        let team = Team(
            teamPhoto: teamPhoto,
            teamName: teamName.trimmingCharacters(in: .whitespacesAndNewlines),
            teamDivision: []
        )

        context.insert(team)

        do {
            try context.save()
            return true
        } catch {
            context.delete(team)
            print("Erro ao salvar time: \(error)")
            return false
        }
    }
}

