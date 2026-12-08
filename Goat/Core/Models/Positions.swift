//
//  Positions.swift
//  Goat
//
//  Created by Andre on 27/11/26.
//

/// Posições táticas de basquete em que um ``Athlete`` pode atuar em quadra.
enum Positions: String, Codable, Hashable, CaseIterable{
    /// Armador (*Point Guard* - posição 1).
    case pointGuard = "Armador"
    /// Pivô (*Center* - posição 5).
    case center = "Pivô"
    /// Ala-armador (*Shooting Guard* - posição 2).
    case shootingGuard = "Ala-armador"
    /// Ala (*Small Forward* - posição 3).
    case smallForward = "Ala"
    /// Ala-pivô (*Power Forward* - posição 4).
    case powerForward = "Ala-Pivô"
}
