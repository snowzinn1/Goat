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

/// ViewModel observável responsável pelo estado, validação e persistência da criação e edição de atletas em ``SheetAddAthlete``.
///
/// Gerencia os campos de entrada do formulário, valida regras de negócio (como nome não vazio,
/// número de camisa entre `0` e `99`, data de nascimento não futura, posição, categoria e divisão selecionadas),
/// carrega a foto selecionada no `PhotosPicker` e insere ou atualiza o ``Athlete`` no `ModelContext`.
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
///
/// ### Validação e Persistência
/// - ``canSave``
/// - ``shirtNumberError``
/// - ``sanitizeShirtNumber(_:)``
/// - ``loadPhoto(from:)``
/// - ``configure(with:in:)``
/// - ``save(context:team:editing:)``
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
    /// Categoria usada para filtrar as divisões disponíveis no formulário.
    var athleteCategory: CategoryName?

    /// Indica se o usuário tentou inserir mais de 2 dígitos ou caracteres inválidos no número da camisa.
    private var shirtNumberOutOfRange = false
    /// Guarda o último valor sanitizado após rejeição para evitar que a reatribuição no `.onChange` limpe o aviso imediatamente.
    @ObservationIgnored private var lastRejectedSanitizedShirtNumber: String?

    // MARK: - Validation

    /// Indica se todos os campos obrigatórios do formulário possuem valores válidos para salvamento.
    ///
    /// Retorna `true` somente quando há nome preenchido (desconsiderando espaços em branco),
    /// posição, categoria e divisão selecionadas, número de camisa inteiro entre `0` e `99` e data de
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

    /// Mensagem de aviso exibida abaixo do campo de número da camisa quando o valor informado está fora do intervalo permitido (`0...99`).
    var shirtNumberError: String? {
        if shirtNumberOutOfRange {
            return "Coloque um número entre 0 e 99"
        }
        guard !shirtNumber.isEmpty else { return nil }
        return parsedShirtNumber == nil ? "Coloque um número entre 0 e 99" : nil
    }

    /// Garante que ``shirtNumber`` contenha apenas dígitos ASCII (`0...9`) com no máximo 2 caracteres.
    ///
    /// Quando caracteres inválidos ou mais de 2 dígitos são informados, o valor é limitado a
    /// no máximo 2 dígitos e o aviso ``shirtNumberError`` é exibido até a próxima edição válida.
    ///
    /// - Parameter newValue: Texto recebido após a edição do campo de número da camisa.
    func sanitizeShirtNumber(_ newValue: String) {
        let digitsOnly = newValue.filter { $0.isASCII && $0.isNumber }
        let limited = String(digitsOnly.prefix(2))

        if limited != newValue {
            shirtNumberOutOfRange = true
            lastRejectedSanitizedShirtNumber = limited
            shirtNumber = limited
            return
        }

        if lastRejectedSanitizedShirtNumber == limited {
            lastRejectedSanitizedShirtNumber = nil
            return
        }

        shirtNumberOutOfRange = false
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

    // MARK: - Edit Configuration

    /// Preenche os campos do formulário com os dados atuais de um atleta para edição.
    ///
    /// - Parameters:
    ///   - athlete: Atleta existente cujos dados serão carregados no formulário.
    ///   - team: Time atual para sincronizar a instância correspondente de ``Division``.
    func configure(with athlete: Athlete, in team: Team) {
        let matchingDivision = team.teamDivision.first { $0.id == athlete.division.id } ?? athlete.division
        shirtNumberOutOfRange = false
        lastRejectedSanitizedShirtNumber = nil
        athletePhoto = athlete.athletePhoto
        athleteName = athlete.athleteName
        birthDate = athlete.birthDate
        shirtNumber = String(athlete.shirtNumber)
        athletePosition = athlete.athletePosition
        athleteCategory = matchingDivision.category
        athleteDivision = matchingDivision
    }

    // MARK: - Save

    /// Valida os dados preenchidos e insere um novo ``Athlete`` ou atualiza o atleta em edição no SwiftData.
    ///
    /// - Parameters:
    ///   - context: Contexto do SwiftData onde o atleta será inserido ou salvo.
    ///   - team: Time ao qual o atleta pertencerá.
    ///   - athleteEditing: Atleta a atualizar. O valor `nil` indica um novo cadastro.
    /// - Returns: `false` se a validação falhar ou `true` após aplicar os dados ao contexto.
    ///   O método ignora erros de `context.save()`, portanto o resultado não confirma a gravação em disco.
    func save(context: ModelContext, team: Team, editing athleteEditing: Athlete? = nil) -> Bool {
        guard canSave,
              let division = athleteDivision,
              let athletePosition,
              let number = parsedShirtNumber else {
            return false
        }

        let trimmedName = athleteName.trimmingCharacters(in: .whitespaces)

        if let athleteEditing {
            athleteEditing.athletePhoto = athletePhoto
            athleteEditing.athleteName = trimmedName
            athleteEditing.birthDate = birthDate
            athleteEditing.shirtNumber = number
            athleteEditing.athletePosition = athletePosition
            athleteEditing.division = division
            athleteEditing.team = team
        } else {
            let athlete = Athlete(
                athletePhoto: athletePhoto,
                athleteName: trimmedName,
                birthDate: birthDate,
                shirtNumber: number,
                athletePosition: athletePosition,
                division: division,
                team: team
            )
            context.insert(athlete)
        }

        try? context.save()
        return true
    }
}
