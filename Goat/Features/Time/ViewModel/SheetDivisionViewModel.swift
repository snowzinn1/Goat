//
//  SheetDivisionViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI
import SwiftData
import Observation

/// ViewModel observável responsável pela validação e criação de uma nova ``Division`` vinculada a um ``Team`` em ``SheetDivision``.
///
/// ### Exemplo de uso
/// ```swift
/// @State private var viewModel = SheetDivisionViewModel()
/// viewModel.division = .sub18
/// viewModel.category = .male
/// let salvou = viewModel.save(context: modelContext, team: meuTime)
/// ```
///
/// ## Topics
///
/// ### Seleção e Persistência
/// - ``division``
/// - ``category``
/// - ``canSave``
/// - ``save(context:team:)``
@Observable
final class SheetDivisionViewModel {
    
    /// Faixa etária selecionada para a nova divisão.
    var division: DivisionsName?
    /// Categoria selecionada para a nova divisão.
    var category: CategoryName?
    
    /// Indica se tanto a faixa etária quanto a categoria foram preenchidas.
    var canSave: Bool {
        division != nil && category != nil
    }
    
    /// Cria uma nova instância de ``Division``, anexa à lista de divisões do ``Team`` e salva no SwiftData.
    ///
    /// - Parameters:
    ///   - context: Contexto do SwiftData onde a divisão será persistida.
    ///   - team: Time que receberá a nova divisão.
    /// - Returns: `true` se a divisão foi criada e salva sem erros; caso contrário, `false`.
    func save(context: ModelContext, team: Team) -> Bool {
        guard let division = division,
              let category = category,
              let divisionName = DivisionsName(rawValue: division.rawValue),
              let divisionCategory = CategoryName(rawValue: category.rawValue) else {
            return false
        }
        
        let newDivision = Division(
            name: divisionName,
            category: divisionCategory
        )
        
        team.teamDivision.append(newDivision)
        
        context.insert(newDivision)
        
        do {
            try context.save()
            return true
        } catch {
            print("Erro ao salvar divisão: \(error)")
            return false
        }
    }
}
