//
//  SheetAddAthleteViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//
import SwiftUI
import SwiftData
import PhotosUI
import Observation

/// ViewModel observável responsável pelo estado, validação e persistência do cadastro de atletas em ``SheetAddAthlete``.
///
/// Gerencia os campos de entrada do formulário, valida regras de negócio (como nome não vazio,
/// número de camisa entre `0` e `99`, data de nascimento não futura, posição e divisão selecionadas),
/// carrega a foto selecionada no `PhotosPicker` e insere a entidade ``Athlete`` no `ModelContext`.
///
/// ### Exemplo de uso
/// ```swift
/// @State private var viewModel = SheetAddAthleteViewModel()
///
/// Button("Salvar") {
///     if viewModel.save(context: modelContext, team: team) {
///         dismiss()
///     }
/// }
/// .disabled(!viewModel.canSave)
/// ```
///
/// ## Topics
///
/// ### Campos do Formulário
/// - ``athleteName``
/// - ``birthDate``
/// - ``shirtNumber``
/// - ``athletePosition``
/// - ``athleteDivision``
/// - ``athletePhoto``
/// - ``athleteCategory``
/// ### Validação e Persistência
/// - ``canSave``
/// - ``loadPhoto(from:)``
/// - ``save(context:team:)``
@Observable
final class SheetAddAthleteViewModel {
    
    /// Divisão selecionada para o atleta.
    var athleteDivision: Division?
    /// Dados binários da imagem de perfil carregada para o atleta.
    var athletePhoto: Data?
    /// Nome digitado para o atleta.
    var athleteName = ""
    /// Data de nascimento selecionada para o atleta. O padrão é a data atual.
    var birthDate = Date()
    /// Texto do número da camisa informado no campo numérico. O padrão é `"0"`.
    var shirtNumber = "0"
    /// Posição em quadra selecionada para o atleta.
    var athletePosition: Positions?
    /// Categoria do divisão que o atleta pertence (feminino ou masculino)
    var athleteCategory: CategoryName?

    // MARK: - Validation

    /// Indica se todos os campos obrigatórios do formulário possuem valores válidos para salvamento.
    ///
    /// Retorna `true` somente quando há nome preenchido (desconsiderando espaços em branco),
    /// posição e divisão selecionadas, número de camisa inteiro entre `0` e `99` e data de
    /// nascimento anterior ou igual ao instante atual.
    var canSave: Bool {
        let hasValidName = !athleteName.trimmingCharacters(in: .whitespaces).isEmpty
        let hasValidPosition = athletePosition != nil
        let hasValidShirtNumber = parsedShirtNumber != nil
        let hasValidBirthDate = birthDate <= Date()
        let hasCategory = athleteCategory != nil
        let hasDivision = athleteDivision != nil
        
        return hasValidName &&
        hasValidPosition &&
        hasValidShirtNumber &&
        hasCategory &&
        hasDivision &&
        hasValidBirthDate
    }

    /// Converte ``shirtNumber`` para inteiro caso esteja dentro do intervalo permitido (`0...99`).
    private var parsedShirtNumber: Int? {
        guard let number = Int(shirtNumber),
              number >= 0,
              number <= 99 else {
            return nil
        }

        return number
    }

    // MARK: - Photo

    /// Carrega de forma assíncrona os bytes de imagem a partir de um item do `PhotosPicker` e atualiza ``athletePhoto``.
    ///
    /// - Parameter item: Item selecionado pelo usuário no seletor de fotos.
    func loadPhoto(from item: PhotosPickerItem) async {
        athletePhoto = try? await item.loadTransferable(type: Data.self)
    }

    // MARK: - Save

    /// Valida os dados preenchidos, cria uma instância de ``Athlete`` e a insere no contexto do SwiftData.
    ///
    /// - Parameters:
    ///   - context: Contexto do SwiftData onde o novo atleta será inserido.
    ///   - team: Time ao qual o atleta pertencerá.
    /// - Returns: `true` se os dados forem válidos e o atleta for inserido com sucesso; caso contrário, `false`.
    func save(context: ModelContext,team: Team) -> Bool {
        guard canSave,
              let division = athleteDivision,
              let athletePosition,
              let number = parsedShirtNumber else {
            return false
        }

        let athlete = Athlete(
            athletePhoto: athletePhoto,
            athleteName: athleteName.trimmingCharacters(in: .whitespaces),
            birthDate: birthDate,
            shirtNumber: number,
            athletePosition: athletePosition,
            division: division,
            team: team
        )

        context.insert(athlete)

        return true
    }
}
