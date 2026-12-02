import SwiftUI
import Playgrounds
import SwiftData
struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Athlete.age, order: .reverse)
    var athetes: [Athlete]
    var serviceAtleta = AthleteServices()
    var service = WorkoutsService()
    var body: some View {
        Button{
            serviceAtleta.createAthlete(athleteName: "Deco", age: 20, height: 1.70, shirtNumber: 13, athletePosition: .armador, skills: [.assists:10], in: context)}
        label: {
            Text("Criar Atleta")
                    }
        ForEach(athetes) {atleta in
            Text(atleta.athleteName)
                .foregroundStyle(.black)
        }
        
        
    }
}

#Preview {
    ContentView()
}


