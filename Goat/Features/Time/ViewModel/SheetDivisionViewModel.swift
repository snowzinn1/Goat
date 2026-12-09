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
    
    /// Verifica se já existe uma divisão com o mesmo nome e categoria no time informado.
    func divisionAlreadyExists(_ division: DivisionsName, category: CategoryName, in team: Team) -> Bool {
        team.teamDivision.contains { existing in
            existing.name == division && existing.category == category
        }
    }
    
    /// Retorna as divisões ainda disponíveis para criação no time, filtrando conforme a categoria selecionada.
    func availableDivisions(for team: Team) -> [DivisionsName] {
        DivisionsName.allCases.filter { divisionName in
            if let category {
                return !divisionAlreadyExists(divisionName, category: category, in: team)
            }
            return CategoryName.allCases.contains { cat in
                !divisionAlreadyExists(divisionName, category: cat, in: team)
            }
        }
    }
    
    /// Retorna as categorias ainda disponíveis para criação no time, filtrando conforme a divisão selecionada.
    func availableCategories(for team: Team) -> [CategoryName] {
        CategoryName.allCases.filter { categoryName in
            if let division {
                return !divisionAlreadyExists(division, category: categoryName, in: team)
            }
            return DivisionsName.allCases.contains { div in
                !divisionAlreadyExists(div, category: categoryName, in: team)
            }
        }
    }
    
    /// Indica se a faixa etária e a categoria foram preenchidas e ainda não existem no time.
    func canSave(for team: Team) -> Bool {
        guard let division, let category else { return false }
        return !divisionAlreadyExists(division, category: category, in: team)
    }
    
    /// Cria uma nova instância de ``Division``, anexa à lista de divisões do ``Team`` e salva no SwiftData.
    ///
    /// - Parameters:
    ///   - context: Contexto do SwiftData onde a divisão será persistida.
    ///   - team: Time que receberá a nova divisão.
    /// - Returns: `true` se a divisão foi criada e salva sem erros; caso contrário, `false`.
    func save(context: ModelContext, team: Team) -> Bool {
        guard let division,
              let category,
              !divisionAlreadyExists(division, category: category, in: team) else {
            return false
        }
        
        let newDivision = Division(
            name: division,
            category: category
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
