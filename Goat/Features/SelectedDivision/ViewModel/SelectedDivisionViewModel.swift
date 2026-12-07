//
//  SelectedDivisionViewModel.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 07/12/26.
//

import Foundation
import SwiftData

@Observable
final class SelectedDivisionViewModel {
    
    var ordemSelecionada: TipoOrdenacao = .alfabeticaAZ
    
    enum TipoOrdenacao {
        case camisaMaior
        case camisaMenor
        case alfabeticaAZ
        case alfabeticaZA
    }
    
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
