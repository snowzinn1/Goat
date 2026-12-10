//
//  TeamService.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

import Foundation

/// Serviço responsável pela atualização de dados cadastrais de entidades ``Team``.
///
/// ### Exemplo de uso
/// ```swift
/// let service = TeamService()
/// service.updateTeamName(in: meuTime, new: "Falcons Basquete")
/// ```
///
/// ## Topics
///
/// ### Atualização
/// - ``updatePhoto(in:new:)``
/// - ``updateTeamName(in:new:)``
struct TeamService{
    
    /// Atualiza a imagem (escudo ou foto) associada a um time.
    ///
    /// - Parameters:
    ///   - team: Instância de ``Team`` que terá a foto atualizada.
    ///   - newPhoto: Dados binários (`Data`) da nova imagem do time.
    func updatePhoto(in team: Team, new newPhoto: Data){
        team.teamPhoto = newPhoto
    }

    /// Atualiza o nome de exibição de um time existente.
    ///
    /// - Parameters:
    ///   - team: Instância de ``Team`` que terá o nome alterado.
    ///   - newTeamName: Novo nome a ser atribuído ao time.
    func updateTeamName(in team: Team, new newTeamName: String){
        team.teamName = newTeamName
    }
    
    
}
