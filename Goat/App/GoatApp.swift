import SwiftUI

import SwiftData
@main struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Athlete.self,Division.self,Team.self,Matches.self,Workouts.self])
    }
}
