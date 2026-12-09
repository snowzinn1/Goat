//
//  CustomPickerOptional.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 08/12/26.
//


import SwiftUI

struct CustomPickerOptional<T: Hashable>: View {

    let title: String
    let options: [T]
    @Binding var selection: T?
    let label: (T) -> String
    var checkmarkColor: Color?

    var body: some View {
        Menu {
            Button {
                selection = nil
            } label: {
                Text("Nenhuma seleção")
            }

            ForEach(options, id: \.self) { option in
                Button {
                    selection = option
                } label: {
                    HStack {
                        Text(label(option))
                        if selection == option {
                            Spacer()
                            Image(systemName: "checkmark")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(checkmarkColor ?? .textPrimary)
                        }
                    }
                }
                .tint(selection == option ? checkmarkColor : nil)
            }

        } label: {
            HStack {
                Text(selection.map { label($0) } ?? title)
                    .font(FontesApp.body)
                    .foregroundStyle(Color.textPrimary)
                
                Spacer()
                
                Image(systemName: "chevron.down")
                    .foregroundStyle(Color.textPrimary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .frame(height: 60)
            .background(Color.separator)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .contentShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}


