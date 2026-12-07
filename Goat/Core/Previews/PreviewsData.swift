//
//  PreviewsData.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import Foundation
import SwiftData
import UIKit

/// Conjunto estático de entidades fictícias para uso em `#Preview` do SwiftUI e sementes iniciais.
///
/// Disponibiliza instâncias pré-relacionadas de ``Team``, ``Division``, ``Athlete``,
/// ``Matches``, ``Workouts`` e ``AthleteMatches``, além de um gerador de avatares em PNG.
struct PreviewData {

    /// Divisões de exemplo utilizadas nas pré-visualizações.
    static let divisions = [
        Division(name: .sub12, category: .male),
        Division(name: .sub15, category: .female)
    ]

    /// Time de exemplo (`"Kapiva Basquete"`) populado com divisões e atletas.
    static let team: Team = {
        let logoData = UIImage(named: "fotoKapiva")?.jpegData(compressionQuality: 0.8)
        let team = Team(
            teamPhoto: logoData,
            teamName: "Kapiva Basquete",
            teamDivision: divisions
        )

        let div0Athletes = [
            Athlete(
                athletePhoto: makeAvatarData(initials: "ZB", shirtNumber: 23, color: .systemOrange),
                athleteName: "Zeca Brito",
                birthDate: Calendar.current.date(byAdding: .year, value: -12, to: .now) ?? .now,
                shirtNumber: 23,
                athletePosition: .shootingGuard,
                division: divisions[0],
                team: team
            ),
            Athlete(
                athletePhoto: makeAvatarData(initials: "NB", shirtNumber: 10, color: .systemBlue),
                athleteName: "Neymar Brito",
                birthDate: Calendar.current.date(byAdding: .year, value: -12, to: .now) ?? .now,
                shirtNumber: 10,
                athletePosition: .pointGuard,
                division: divisions[0],
                team: team
            ),
            Athlete(
                athletePhoto: makeAvatarData(initials: "LS", shirtNumber: 7, color: .systemIndigo),
                athleteName: "Lucas Santos",
                birthDate: Calendar.current.date(byAdding: .year, value: -11, to: .now) ?? .now,
                shirtNumber: 7,
                athletePosition: .smallForward,
                division: divisions[0],
                team: team
            ),
            Athlete(
                athletePhoto: makeAvatarData(initials: "PH", shirtNumber: 15, color: .systemTeal),
                athleteName: "Pedro Henrique",
                birthDate: Calendar.current.date(byAdding: .year, value: -12, to: .now) ?? .now,
                shirtNumber: 15,
                athletePosition: .center,
                division: divisions[0],
                team: team
            )
        ]

        let div1Athletes = [
            Athlete(
                athletePhoto: makeAvatarData(initials: "AC", shirtNumber: 8, color: .systemPurple),
                athleteName: "Ana Clara",
                birthDate: Calendar.current.date(byAdding: .year, value: -14, to: .now) ?? .now,
                shirtNumber: 8,
                athletePosition: .pointGuard,
                division: divisions[1],
                team: team
            ),
            Athlete(
                athletePhoto: makeAvatarData(initials: "BL", shirtNumber: 11, color: .systemPink),
                athleteName: "Beatriz Lima",
                birthDate: Calendar.current.date(byAdding: .year, value: -15, to: .now) ?? .now,
                shirtNumber: 11,
                athletePosition: .shootingGuard,
                division: divisions[1],
                team: team
            )
        ]

        divisions[0].athlete = div0Athletes
        divisions[1].athlete = div1Athletes
        team.athletes = div0Athletes + div1Athletes

        return team
    }()

    /// Lista de todos os atletas pertencentes ao time de exemplo ``team``.
    static var athletes: [Athlete] {
        team.athletes
    }

    /// Partidas de exemplo (futuras e encerradas) utilizadas nas pré-visualizações.
    static let matches = [
        Matches(team: team, opponentTeam: "USPA", championship: "Copinha", date: .now, division: divisions[0], status: .future),
        Matches(team: team, opponentTeam: "Corinthians", championship: "Paulista", date: Calendar.current.date(byAdding: .day, value: 3, to: .now) ?? .now, division: divisions[0], status: .future),
        Matches(team: team, opponentTeam: "Falcões", championship: "Copa Universitária", date: Calendar.current.date(byAdding: .day, value: -4, to: .now) ?? .now, division: divisions[1], status: .closed)
    ]

    /// Sessões de treino de exemplo (futura e encerrada) para pré-visualização.
    static let workouts = [
        Workouts(team: team, date: Calendar.current.date(byAdding: .day, value: 1, to: .now) ?? .now, division: divisions[0], status: .future),
        Workouts(team: team, date: Calendar.current.date(byAdding: .day, value: -2, to: .now) ?? .now, division: divisions[1], status: .closed)
    ]

    /// Registros estatísticos individuais por partida associados aos atletas de exemplo.
    static let athleteMatches: [AthleteMatches] = [
        AthleteMatches(athlete: athletes[0], matches: matches[0], skills: [.points: 30, .rebounds: 12, .assists: 8, .block: 3, .steal: 4, .turnovers: 2]),
        AthleteMatches(athlete: athletes[0], matches: matches[1], skills: [.points: 20, .rebounds: 10, .assists: 6, .block: 2, .steal: 3, .turnovers: 4]),

        AthleteMatches(athlete: athletes[1], matches: matches[0], skills: [.points: 15, .rebounds: 5, .assists: 12, .block: 1, .steal: 5, .turnovers: 3]),
        AthleteMatches(athlete: athletes[1], matches: matches[1], skills: [.points: 25, .rebounds: 8, .assists: 10, .block: 2, .steal: 2, .turnovers: 1]),

        AthleteMatches(athlete: athletes[2], matches: matches[0], skills: [.points: 12, .rebounds: 7, .assists: 4, .block: 1, .steal: 2, .turnovers: 3]),
        AthleteMatches(athlete: athletes[2], matches: matches[1], skills: [.points: 18, .rebounds: 9, .assists: 5, .block: 3, .steal: 1, .turnovers: 2]),

        AthleteMatches(athlete: athletes[3], matches: matches[0], skills: [.points: 8, .rebounds: 15, .assists: 2, .block: 5, .steal: 1, .turnovers: 2]),
        AthleteMatches(athlete: athletes[3], matches: matches[1], skills: [.points: 12, .rebounds: 13, .assists: 3, .block: 4, .steal: 2, .turnovers: 3]),

        AthleteMatches(athlete: athletes[4], matches: matches[2], skills: [.points: 22, .rebounds: 6, .assists: 9, .block: 2, .steal: 3, .turnovers: 2]),
        AthleteMatches(athlete: athletes[5], matches: matches[2], skills: [.points: 14, .rebounds: 11, .assists: 5, .block: 4, .steal: 2, .turnovers: 1])
    ]

    /// Gera uma imagem circular em formato PNG contendo as iniciais e o número da camisa de um atleta.
    ///
    /// - Parameters:
    ///   - initials: Iniciais exibidas no centro do avatar (ex.: `"AC"`).
    ///   - shirtNumber: Número da camisa renderizado abaixo das iniciais.
    ///   - color: Cor sólida de preenchimento do fundo circular.
    /// - Returns: Dados PNG (`Data`) da imagem renderizada, ou `nil` em caso de falha.
    static func makeAvatarData(
        initials: String,
        shirtNumber: Int,
        color: UIColor
    ) -> Data? {
        let size = CGSize(width: 96, height: 96)
        let format = UIGraphicsImageRendererFormat()
        format.scale = 2
        let renderer = UIGraphicsImageRenderer(size: size, format: format)

        let image = renderer.image { _ in
            let rect = CGRect(origin: .zero, size: size)
            color.setFill()
            UIBezierPath(ovalIn: rect).fill()

            let paragraph = NSMutableParagraphStyle()
            paragraph.alignment = .center

            let initialsAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 32, weight: .bold),
                .foregroundColor: UIColor.white,
                .paragraphStyle: paragraph
            ]
            let numberAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 16, weight: .semibold),
                .foregroundColor: UIColor.white.withAlphaComponent(0.85),
                .paragraphStyle: paragraph
            ]

            (initials as NSString).draw(
                in: CGRect(x: 0, y: 20, width: size.width, height: 38),
                withAttributes: initialsAttributes
            )
            ("#\(shirtNumber)" as NSString).draw(
                in: CGRect(x: 0, y: 58, width: size.width, height: 22),
                withAttributes: numberAttributes
            )
        }

        return image.pngData()
    }
}

/// Contêiner do SwiftData configurado exclusivamente em memória e populado com ``PreviewData`` para uso em `#Preview`.
@MainActor
let previewContainer: ModelContainer = {
    let schema = Schema([
        Team.self,
        Athlete.self,
        Division.self,
        AthleteMatches.self,
        Matches.self,
        Workouts.self
    ])
    let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: schema, configurations: [configuration])

    let context = container.mainContext

    for division in PreviewData.divisions {
        context.insert(division)
    }

    context.insert(PreviewData.team)

    for athlete in PreviewData.athletes {
        context.insert(athlete)
    }

    for match in PreviewData.matches {
        context.insert(match)
    }

    for workout in PreviewData.workouts {
        context.insert(workout)
    }

    for athleteMatch in PreviewData.athleteMatches {
        context.insert(athleteMatch)
    }

    try? context.save()
    return container
}()
