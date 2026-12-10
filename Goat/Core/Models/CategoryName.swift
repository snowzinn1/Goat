//
//  Category.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

/// Categorias de naipe/modalidade utilizadas na classificação de uma ``Division``.
enum CategoryName: String,Codable, Hashable, CaseIterable{
    /// Categoria masculina.
    case male = "Masculino"
    /// Categoria feminina.
    case female = "Feminino"
    
}

