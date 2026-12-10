//
//  SelectedDivisionViewModel.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 07/12/26.
//

import Foundation
import SwiftData

/// ViewModel observável responsável pela filtragem e ordenação dos atletas exibidos em ``SelectedDivisionScreen``.
///
/// ### Exemplo de uso
/// ```swift
/// @State private var viewModel = SelectedDivisionViewModel()
/// viewModel.ordemSelecionada = .camisaMenor
/// let elenco = viewModel.atletasFiltradosEOrdenados(de: athletes, para: division)
/// ```
///
/// ## Topics
///
/// ### Ordenação e Filtragem
/// - ``ordemSelecionada``
/// - ``TipoOrdenacao``
/// - ``atletasFiltradosEOrdenados(de:para:)``
@Observable
final class SelectedDivisionViewModel {
    
    /// Critério de ordenação ativo para o elenco da divisão. O padrão é ``TipoOrdenacao/alfabeticaAZ``.
    var ordemSelecionada: TipoOrdenacao = .alfabeticaAZ
    
    /// Critérios de ordenação disponíveis para a lista de atletas da divisão.
    enum TipoOrdenacao {
        /// Ordena do maior para o menor número de camisa.
        case camisaMaior
        /// Ordena do menor para o maior número de camisa.
        case camisaMenor
        /// Ordena pelo nome do atleta em ordem alfabética crescente (`A` até `Z`).
        case alfabeticaAZ
        /// Ordena pelo nome do atleta em ordem alfabética decrescente (`Z` até `A`).
        case alfabeticaZA
    }
    
    /// Filtra a coleção global de atletas pela divisão informada e aplica a ordenação definida em ``ordemSelecionada``.
    ///
    /// - Parameters:
    ///   - todosAtletas: Lista de todos os atletas consultados no SwiftData.
    ///   - divisaoAtual: Divisão (``Division``) utilizada como critério de filtro.
    /// - Returns: Array de ``Athlete`` pertencentes à divisão e ordenados conforme o critério selecionado.
    func atletasFiltradosEOrdenados(de todosAtletas: [Athlete], para divisaoAtual: Division) -> [Athlete] {
        //filtrando os atletas
        let filtrados = todosAtletas.filter { (atleta: Athlete) -> Bool in
            atleta.division.id == divisaoAtual.id
        }

        //ordenar os atletas
        switch ordemSelecionada {
        case .camisaMenor:
            return filtrados.sorted { $0.shirtNumber < $1.shirtNumber }
        case .camisaMaior:
            return filtrados.sorted { $0.shirtNumber > $1.shirtNumber }
        case .alfabeticaAZ:
            return filtrados.sorted { $0.athleteName < $1.athleteName }
        case .alfabeticaZA:
            return filtrados.sorted { $0.athleteName > $1.athleteName }
        }
    }
}
