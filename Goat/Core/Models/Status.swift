//
//  Status.swift
//  Goat
//
//  Created by Andre on 30/11/26.
//

/// Estados possíveis do ciclo de vida de partidas (``Matches``) e treinos (``Workouts``).
enum Status:String,Codable,CaseIterable,Hashable{
    /// Eventos agendados ou ainda em aberto.
    case future = "Futuras"
    /// Eventos já concluídos/encerrados.
    case closed = "Encerradas"
}
