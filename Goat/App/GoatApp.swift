import Foundation
import SwiftData
import SwiftUI
import UIKit

/// Ponto de entrada principal da aplicação Goat.
///
/// Configura o `ModelContainer` do SwiftData com mecanismos de recuperação automática
/// em caso de incompatibilidade do arquivo de banco local e popula dados iniciais de demonstração
/// quando o armazenamento está vazio.
@main
struct MyApp: App {
    /// Contêiner principal de persistência do SwiftData injetado na cena raiz.
    let container: ModelContainer

    /// Inicializa o esquema do SwiftData, prepara o armazenamento em disco (ou memória em fallback) e executa a carga inicial.
    init() {
        let schema = Schema([
            Athlete.self,
            Division.self,
            Team.self,
            Matches.self,
            Workouts.self,
            AthleteMatches.self
        ])

        let appSupportDir = URL.applicationSupportDirectory
        try? FileManager.default.createDirectory(at: appSupportDir, withIntermediateDirectories: true)
        let storeURL = appSupportDir.appending(path: "default.store")
        let defaultConfig = ModelConfiguration(schema: schema)
        let explicitConfig = ModelConfiguration(schema: schema, url: storeURL)

        if let loaded = try? ModelContainer(for: schema, configurations: [explicitConfig]) {
            container = loaded
        } else {
            // Remove todos os arquivos default.store / -shm / -wal usando URLs reais
            // (sem converter por url.path() percent-encoded, que transforma "Application Support" em "%20").
            Self.removeStoreFiles(matchingPrefix: "default.store", in: appSupportDir)
            Self.removeStoreFiles(
                matchingPrefix: defaultConfig.url.lastPathComponent,
                in: defaultConfig.url.deletingLastPathComponent()
            )

            if let recreated = try? ModelContainer(for: schema, configurations: [explicitConfig]) {
                container = recreated
            } else if let fallbackStore = try? ModelContainer(
                for: schema,
                configurations: [ModelConfiguration(schema: schema, url: appSupportDir.appending(path: "GoatV2.store"))]
            ) {
                container = fallbackStore
            } else {
                let memoryConfig = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
                container = try! ModelContainer(for: schema, configurations: [memoryConfig])
            }
        }

        Self.seedInitialDataIfNeeded(in: container.mainContext)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }

    private static func removeStoreFiles(matchingPrefix prefix: String, in directory: URL) {
        for suffix in ["", "-shm", "-wal"] {
            let fileURL = directory.appending(path: prefix + suffix)
            try? FileManager.default.removeItem(at: fileURL)
        }

        if let contents = try? FileManager.default.contentsOfDirectory(
            at: directory,
            includingPropertiesForKeys: nil
        ) {
            for fileURL in contents where fileURL.lastPathComponent.hasPrefix(prefix) {
                try? FileManager.default.removeItem(at: fileURL)
            }
        }
    }

    private static func seedInitialDataIfNeeded(in context: ModelContext) {
        do {
            let targetTeam: Team
            if let existingTeam = try context.fetch(FetchDescriptor<Team>()).first {
                if existingTeam.teamPhoto == nil {
                    existingTeam.teamPhoto = UIImage(named: "fotoKapiva")?.jpegData(compressionQuality: 0.8)
                }
                targetTeam = existingTeam
            } else {
                let divSub15 = Division(name: .sub15, category: .female)
                let divSub12 = Division(name: .sub12, category: .male)
                let teamLogoData = UIImage(named: "fotoKapiva")?.jpegData(compressionQuality: 0.8)
                let teamTeste = Team(
                    teamPhoto: teamLogoData,
                    teamName: "Kapiva Basquete",
                    teamDivision: [divSub15, divSub12]
                )
                context.insert(teamTeste)
                targetTeam = teamTeste
            }

            let existingDivisions = try context.fetch(FetchDescriptor<Division>())
            let targetDivisions: [Division]
            if existingDivisions.isEmpty {
                let divisionTeste = Division(name: .sub15, category: .female)
                targetTeam.teamDivision.append(divisionTeste)
                context.insert(divisionTeste)
                targetDivisions = [divisionTeste]
            } else {
                targetDivisions = existingDivisions
            }

            if try context.fetchCount(FetchDescriptor<Athlete>()) == 0 {
                for division in targetDivisions {
                    for athlete in makeMockAthletes(for: division, team: targetTeam) {
                        context.insert(athlete)
                    }
                }
            }

            if try context.fetchCount(FetchDescriptor<Matches>()) == 0,
               let matchDivision = targetTeam.teamDivision.first ?? targetDivisions.first {
                let matchFuture = Matches(
                    team: targetTeam,
                    opponentTeam: "Falcões",
                    championship: "Copa Universitária",
                    date: .now,
                    division: matchDivision,
                    status: .future
                )
                let matchSecond = Matches(
                    team: targetTeam,
                    opponentTeam: "USPA",
                    championship: "Copinha",
                    date: Calendar.current.date(byAdding: .day, value: 3, to: .now) ?? .now,
                    division: matchDivision,
                    status: .future
                )
                context.insert(matchFuture)
                context.insert(matchSecond)
            }

            if try context.fetchCount(FetchDescriptor<Workouts>()) == 0,
               let workoutDivision = targetTeam.teamDivision.first ?? targetDivisions.first {
                let workoutTeste = Workouts(
                    team: targetTeam,
                    date: Calendar.current.date(byAdding: .day, value: 1, to: .now) ?? .now,
                    division: workoutDivision,
                    status: .future
                )
                context.insert(workoutTeste)
            }

            if context.hasChanges {
                try context.save()
            }
        } catch {
            print("Aviso ao popular mocks iniciais: \(error)")
        }
    }

    /// Cria uma coleção padrão de atletas de demonstração para popular uma divisão inicial.
    ///
    /// - Parameters:
    ///   - division: Divisão à qual os atletas gerados serão associados.
    ///   - team: Time opcional ao qual os atletas serão vinculados. O padrão é `nil`.
    /// - Returns: Array de instâncias ``Athlete`` com fotos de avatar geradas automaticamente.
    static func makeMockAthletes(for division: Division, team: Team? = nil) -> [Athlete] {
        let specs: [(name: String, initials: String, age: Int, number: Int, position: Positions, color: UIColor)] = [
            ("Ana Clara", "AC", 15, 7, .pointGuard, .systemOrange),
            ("Beatriz Lima", "BL", 15, 11, .shootingGuard, .systemBlue),
            ("Camila Souza", "CS", 14, 23, .smallForward, .systemIndigo),
            ("Júlia Martins", "JM", 15, 34, .powerForward, .systemTeal),
            ("Mariana Alves", "MA", 15, 50, .center, .systemPurple)
        ]

        return specs.map { spec in
            Athlete(
                athletePhoto: PreviewData.makeAvatarData(
                    initials: spec.initials,
                    shirtNumber: spec.number,
                    color: spec.color
                ),
                athleteName: spec.name,
                birthDate: Calendar.current.date(byAdding: .year, value: -spec.age, to: .now) ?? .now,
                shirtNumber: spec.number,
                athletePosition: spec.position,
                division: division,
                team: team
            )
        }
    }
}
