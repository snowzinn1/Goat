//
//  EditTeamViewModel.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 08/12/26.
//


import SwiftUI
import SwiftData
import PhotosUI
import Observation

/// ViewModel observável responsável pelo estado, validação e atualização de um ``Team`` em ``EditTeamSheet``.
@Observable
final class EditTeamViewModel {

    /// Dados binários da imagem atual ou recém-selecionada do time.
    var teamPhoto: Data?

    /// Nome do time em edição.
    var teamName: String = ""

    /// Referência ao time original que está sendo editado.
    private let team: Team

    init(team: Team) {
        self.team = team
        self.teamName = team.teamName
        self.teamPhoto = team.teamPhoto
    }

    // MARK: - Validation

    /// Indica se o formulário possui um nome válido (não vazio após remover espaços).
    var canSave: Bool {
        !teamName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    // MARK: - Photo

    /// Carrega de forma assíncrona os bytes de imagem a partir do `PhotosPickerItem` selecionado.
    func loadPhoto(from item: PhotosPickerItem) async {
        teamPhoto = try? await item.loadTransferable(type: Data.self)
    }

    // MARK: - Save

    /// Atualiza os dados do ``Team`` existente no SwiftData.
    ///
    /// - Returns: `true` se os dados forem válidos e aplicados com sucesso; caso contrário, `false`.
    func save() -> Bool {
        guard canSave else { return false }

        team.teamName = teamName.trimmingCharacters(in: .whitespaces)
        team.teamPhoto = teamPhoto
        return true
    }
}