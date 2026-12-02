//
//  SelectTeamButton.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import SwiftUI


struct SelectTeamButton : View {
    let action: () -> Void
    var body: some View {
        Button(action:action){
            HStack{
                Text("Selecione o time")
                    .font(FontesApp.body)
                    .foregroundStyle(.textTertiary)
                    
                Spacer()
                Image(systemName: "chevron.down")
                    .foregroundStyle(.textTertiary)
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity)
            .frame(minHeight: 59)
            .background(Color.separator)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    
   
}
#Preview{
    VStack(){
        SelectTeamButton(
            action: {}
        )
    }
    .frame(width: 300)
}
