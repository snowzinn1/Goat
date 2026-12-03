//
//  BarAddToken.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import SwiftUI


struct BarAddToken: View{
    let canvasViewModel = CanvasViewModel()
    let onAddToken: (Positions) -> Void
    var body: some View{
        HStack{
            ForEach(Positions.allCases, id: \.self) { position in
                Button{
                    onAddToken(position)
                }label: {
                    VStack{
                        Text("\(canvasViewModel.definePositionAbreviation(to: position.rawValue).uppercased())")
                            .padding()
                            .frame(width: 70,height: 70)
                            .font(FontesApp.largeTitle)
                            .foregroundStyle(Color.white)
                            .background(Color.black)
                            .clipShape(Circle())
                        Text(position.rawValue.uppercased())
                            .font(FontesApp.caption)
                            .foregroundStyle(Color.textPrimary)
                    }
                    .padding(.horizontal)
                }
               
            }
        }
        .padding()        
    }
}

