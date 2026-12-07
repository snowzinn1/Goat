//
//  CustomPicker.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 07/12/26.
//

import SwiftUI

struct CustomPicker<T: Hashable & CaseIterable & RawRepresentable>: View where T.RawValue == String {
    
    let title: String
    let options: T.AllCases
    @Binding var selection: T?
    
    var body: some View {
        Menu {
            ForEach(Array(options), id: \.self) { option in
                Button {
                    selection = option
                } label: {
                    Text(option.rawValue)
                }
            }
        } label: {
            HStack {
                Text(selection?.rawValue ?? title)
                    .font(FontesApp.body)
                    .foregroundStyle(Color.primary)
                
                Spacer()
                
                Image(systemName: "chevron.down")
                    .foregroundStyle(Color.textPrimary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .frame(height: 60)
            .background(Color.surfaceSecondary)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .contentShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}
