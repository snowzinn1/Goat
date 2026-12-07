//
//  DivisionView.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI

/// Tela de visualização das divisões vinculadas a um ``Team`` selecionado.
///
/// Exibe o cabeçalho ``BannerTeam`` com a identificação visual da equipe no topo da tela.
struct DivisionView : View {
    /// Time cujas divisões estão sendo visualizadas.
    let team: Team
    
    var body: some View {
        VStack{
            BannerTeam(team: team)
                .frame(maxWidth: .infinity)
        }
        
        HStack(){
            
        }
        
    }
}


#Preview {
    DivisionView(team: PreviewData.team)
}
