//
//  Skills.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

/// Fundamentos estatísticos monitorados para cada atleta durante as partidas.
enum Skills: String,Codable, Hashable, CaseIterable{
    /// Total de pontos convertidos.
    case points = "Pontos"
    /// Rebotes ofensivos e defensivos recuperados.
    case rebounds = "Rebotes"
    /// Passes decisivos que resultaram em cesta.
    case assists = "Assistências"
    /// Arremessos adversários bloqueados (tocos).
    case block = "Toco"
    /// Bolas recuperadas diretamente do adversário.
    case steal = "Roubos de Bola"
    /// Desperdícios de posse de bola (*turnovers*).
    case turnovers = "Erros"
}

