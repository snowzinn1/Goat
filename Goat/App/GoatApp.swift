import SwiftUI
import SwiftData

@main
struct MyApp: App {
    let container: ModelContainer

    init() {
        do {
            container = try ModelContainer(
                for: Athlete.self, Division.self, Team.self, Matches.self, Workouts.self, AthleteMatches.self
            )
            let context = container.mainContext
            if try context.fetchCount(FetchDescriptor<Team>()) == 0 {
                let divisionTeste = Division(name: .sub15, category: .female)
                let teamTeste = Team(teamName: "Kapiva", teamDivision: [divisionTeste])
                context.insert(teamTeste)
                try context.save()
            }
        } catch {
            fatalError("Erro ao inicializar o ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
}
