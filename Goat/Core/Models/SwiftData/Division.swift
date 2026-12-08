//
//  Divisao.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

import SwiftData
import Foundation

/// Modelo persistente do SwiftData que representa uma divisão (faixa etária e categoria) de um time.
///
/// Gerencia relacionamentos em cascata (`.cascade`) com os atletas (``Athlete``), treinos (``Workouts``)
/// e partidas (``Matches``) vinculados à divisão.
@Model
class Division{
    
    /// Identificador único da divisão.
    var id: UUID
    /// Faixa etária da divisão (por exemplo, ``DivisionsName/sub15`` ou ``DivisionsName/sub18``).
    var name: DivisionsName
    /// Lista de atletas pertencentes à divisão (removidos em cascata junto com a divisão).
    @Relationship(deleteRule: .cascade, inverse: \Athlete.division)
    var athlete: [Athlete]?
    /// Lista de treinos agendados ou encerrados para esta divisão.
    @Relationship(deleteRule: .cascade, inverse: \Workouts.division)
    var workouts: [Workouts]?
    /// Lista de partidas disputadas ou agendadas por esta divisão.
    @Relationship(deleteRule: .cascade, inverse: \Matches.division)
    var matches: [Matches]?
    /// Categoria de gênero da divisão (``CategoryName``).
    var category: CategoryName
    
    /// Cria uma nova instância de ``Division`` com faixa etária e categoria definidas.
    ///
    /// - Parameters:
    ///   - name: Faixa etária da divisão (``DivisionsName``).
    ///   - category: Categoria da divisão (``CategoryName``).
    init(name: DivisionsName,category: CategoryName) {
        self.id = UUID()
        self.name = name
        self.category = category
    }
}
