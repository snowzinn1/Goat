//
//  CardWorkout.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 30/11/26.
//

import SwiftUI

struct CardWorkout: View {
    let workout: Workouts

    private var dateText: String {
        let day = workout.date.formatted(date: .numeric, time: .omitted)
        let time = workout.date.formatted(date: .omitted, time: .shortened)
        return "\(day) · \(time)"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            logo

            VStack(alignment: .leading, spacing: 4) {
                Text(workout.team.teamName)
                    .font(FontesApp.title2)
                    .foregroundStyle(.textPrimary)
                    .lineLimit(1)

                Text(dateText)
                    .font(FontesApp.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.separator)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private var logo: some View {
        Image(systemName: "basketball.fill")
            .font(.system(size: 24))
            .frame(width: 56, height: 56)
            .background(.secondary.opacity(0.15))
            .clipShape(Circle())
    }
}

#Preview {
    let teamMock = Team(teamName: "Kapiva", teamDivision: [])
    let divisionMock = Division(name: .sub12, category: .female)
    let mock = Workouts(team: teamMock, date: Date(), division: divisionMock, status: .future)

    CardWorkout(workout: mock)
        .frame(width: 320)
        .padding()
        .background(Color(.background))
}
