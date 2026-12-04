//
//  AthleteSelectionRow.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 03/12/26.
//

import SwiftUI

struct AthleteSelectionRow: View {
    let athlete: Athlete
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(athlete.athleteName)
                    .font(FontesApp.body)
                    .foregroundStyle(.textPrimary)

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundStyle(.textPrimary)
                }
            }
            .padding(.horizontal, 24)
            .frame(maxWidth: .infinity, minHeight: 72)
            .background(Color.separator)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
