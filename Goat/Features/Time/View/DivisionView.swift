//
//  DivisionView.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI

struct DivisionView : View {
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
