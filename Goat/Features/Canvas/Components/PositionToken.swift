//
//  PositionToken.swift
//  Goat
//
//  Created by Andre on 03/12/26.
//

import SwiftUI

struct PositionToken: View{
    var position: String
    @Binding var offset: CGSize
    @State private var dragOffset: CGSize = .zero
    
    var body: some View {
        Text("\(definePositionAbreviation(to: position).uppercased())")
            .padding()
            .font(FontesApp.largeTitle)
            .foregroundStyle(Color.white)
            .background(Color.black)
            .clipShape(Circle())
            .offset(
                x: offset.width + dragOffset.width,
                y: offset.height + dragOffset.height
            )
            .gesture(
                DragGesture(coordinateSpace: .global)
                    .onChanged { value in
                        dragOffset = value.translation
                    }
                    .onEnded { value in
                        offset.width += value.translation.width
                        offset.height += value.translation.height
                        dragOffset = .zero
                    }
            )
    }
    
    func definePositionAbreviation(to position: String) -> String{
        var indexTraco = 0
        for i in position.enumerated(){
            if i.element ==  "-"{
                indexTraco = i.offset
            }
        }
        print(position[position.startIndex])
        print(position.index(position.startIndex, offsetBy: indexTraco))
        if indexTraco > 0{
            return "\(position[position.startIndex])\(position[position.index(position.startIndex, offsetBy: indexTraco + 1)])"
        }else{
            return "\(position[position.startIndex])\(position[position.index(position.startIndex,offsetBy: 1)])"
            
        }
    }
    
}
