//
//  Divisions.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

/// Faixas etárias padronizadas disponíveis para classificação de uma ``Division``.
enum DivisionsName: String,Codable,Hashable,CaseIterable{
    /// Categoria para atletas com até 12 anos.
    case sub12 = "Sub-12"
    /// Categoria para atletas com até 15 anos.
    case sub15 = "Sub-15"
    /// Categoria para atletas com até 17 anos.
    case sub17 = "Sub-17"
    /// Categoria para atletas com até 18 anos.
    case sub18 = "Sub-18"
    /// Categoria para atletas com até 20 anos.
    case sub20 = "Sub-20"
    /// Categoria para atletas com até 21 anos.
    case sub21 = "Sub-21"
    /// Categoria para atletas com até 21 anos.
    case universitario = "Universitário"
}
