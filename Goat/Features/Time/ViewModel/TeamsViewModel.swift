//
//  TeamsViewModel.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 03/12/26.
//

import Foundation
import SwiftData

@Observable
final class TeamsViewModel {
    
    var ordemSelecionada: TipoOrdenacao = .maisRecente
    
    enum TipoOrdenacao {
        case maisRecente
        case maisAntiga
        case alfabeticaAZ
        case alfabeticaZA
    }
    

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
