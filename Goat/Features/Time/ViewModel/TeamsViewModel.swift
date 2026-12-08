//
//  TeamsViewModel.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 03/12/26.
//

import Foundation
import SwiftData

/// ViewModel observável responsável pelo estado e lógica de ordenação da listagem de times em `TeamsScreen`.
///
/// Mantém o critério ativo em ``ordemSelecionada`` e ordena coleções de ``Team`` por data de criação
/// ou ordem alfabética do nome da equipe.
///
/// ### Exemplo de uso
/// ```swift
/// @State private var viewModel = TeamsViewModel()
///
/// viewModel.ordemSelecionada = .alfabeticaAZ
/// let timesOrdenados = viewModel.ordenar(teams)
/// ```
///
/// ## Topics
///
/// ### Ordenação
/// - ``ordemSelecionada``
/// - ``TipoOrdenacao``
/// - ``ordenar(_:)``
@Observable
final class TeamsViewModel {
    
    /// Critério de ordenação atualmente selecionado pelo usuário. O padrão é ``TipoOrdenacao/maisRecente``.
    var ordemSelecionada: TipoOrdenacao = .maisRecente
    
    /// Opções de classificação disponíveis para a lista de times.
    enum TipoOrdenacao {
        /// Ordena da equipe criada mais recentemente para a mais antiga.
        case maisRecente
        /// Ordena da equipe criada há mais tempo para a mais recente.
        case maisAntiga
        /// Ordena pelo nome do time em ordem alfabética crescente (`A` até `Z`).
        case alfabeticaAZ
        /// Ordena pelo nome do time em ordem alfabética decrescente (`Z` até `A`).
        case alfabeticaZA
    }
    

    /// Retorna uma nova lista de times ordenada de acordo com ``ordemSelecionada``.
    ///
    /// - Parameter teams: Array original de ``Team`` obtido da consulta do SwiftData.
    /// - Returns: Novo array de ``Team`` classificado pelo critério ativo.
    func ordenar(_ teams: [Team]) -> [Team] {
        switch ordemSelecionada {
        case .maisRecente:
            return teams.sorted { $0.dataCriacao > $1.dataCriacao }
        case .maisAntiga:
            return teams.sorted { $0.dataCriacao < $1.dataCriacao }
        case .alfabeticaAZ:
            return teams.sorted { $0.teamName < $1.teamName }
        case .alfabeticaZA:
            return teams.sorted { $0.teamName > $1.teamName }
        }
    }
}
