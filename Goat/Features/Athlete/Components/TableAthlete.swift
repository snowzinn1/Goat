//
//  TableAthlete.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import SwiftUI

struct TableAthlete : View {
    var divisions1 = PreviewData.divisions

       var team = PreviewData.team

       var athletes1 = PreviewData.athletes

       var matches1 = PreviewData.matches

       var athletesmatches = PreviewData.athleteMatches
    
    var body: some View {
        Table(athletes1){
            TableColumn("Nome") { athlete in
                  Text(athlete.athleteName)
              }

              TableColumn("Nº") { athlete in
                  Text("\(athlete.shirtNumber)")
              }
            
        }
    }
}

#Preview {
    TableAthlete()
}


