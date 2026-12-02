////
////  TableAthlete.swift
////  Goat
////
////  Created by Guilherme Alves de Souza on 02/12/26.
////
//
//import SwiftUI
//
//struct TableAthlete : View {
//    @State var divisions = [Division(name: .sub12, category: .male),Division()    ]
//    @State var athletes = [
//        Athlete(athletePhoto: nil, athleteName: "zeca brito", age: 20, height: 1.98, shirtNumber: 23, athletePosition: .armador, skills: [.points:20, .rebounds:10, .assists: 10, .block: 4, .steal: 2,.turnovers:5])
//    ]
//    var body: some View {
//        Table(athletes){
//            TableColumn("Nome") { athlete in
//                  Text(athlete.athleteName)
//              }
//
//              TableColumn("Nº") { athlete in
//                  Text("\(athlete.shirtNumber)")
//              }
//            
//        }
//    }
//}
//
//#Preview {
//    TableAthlete()
//}
