//
//  AthletePicker.swift
//  Goat
//
//  Created by Andre on 04/12/26.
//

import SwiftData
import SwiftUI
import UIKit

/// Seletor rolável de avatares dos atletas participantes da divisão de uma partida (``Matches``).
///
/// Adapta sua orientação automaticamente entre lista vertical em layouts `.regular` (iPad)
/// e carrossel horizontal em layouts `.compact` (iPhone), destacando o ``selectedAthlete`` ativo
/// com borda na cor de ação e selo com o número da camisa.
struct AthletePicker: View{
    /// Partida de cuja divisão os atletas serão listados.
    var match: Matches
    /// Vínculo reativo com o atleta atualmente selecionado para edição/consulta de estatísticas.
    @Binding var selectedAthlete: Athlete?
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    private var isIpadLayout: Bool{
        horizontalSizeClass == .regular
    }
    var body: some View{
        if isIpadLayout{
                    VStack(alignment:.center){
                        ScrollView(.vertical,showsIndicators: false){
                            VStack(spacing: 40){
                                ForEach(match.division.athlete ?? []){ athlete in
                                    if let photo = athlete.athletePhoto{
                                        if let athletePhoto = UIImage(data: photo){
                                            Button {
                                                selectedAthlete = athlete
                                            } label: {
                                                Image(uiImage: athletePhoto)
                                                    .resizable()
                                                    .frame(width: 100, height: 100)
                                                    .clipShape(Circle())
                                                    .overlay {
                                                        Circle()
                                                            .stroke(
                                                                selectedAthlete?.athleteid == athlete.athleteid ? Color.action : .clear,
                                                                lineWidth: 4
                                                            )
                                                    }
                                                    .overlay {
                                                        Text("#\(athlete.shirtNumber)")
                                                            .font(FontesApp.callout)
                                                            .foregroundStyle(Color.white)
                                                            .padding()
                                                            .background(Color.cardBackground)
                                                            .clipShape(Circle())
                                                            .offset(x: 35, y: 40)
                                                    }
                                            }
                                        }
                                    }
                                }
                            }
                            .padding(10)
                }
                    .padding()
            }
                .padding()
            
            .glassEffect()
        }else{
            HStack(alignment:.center,spacing:25){
                ScrollView(isIpadLayout ?.vertical : .horizontal,showsIndicators: false){
                    HStack(alignment: .center, spacing: 25){
                        ForEach(match.division.athlete ?? []){ athlete in
                            if let photo = athlete.athletePhoto{
                                if let athletePhoto = UIImage(data: photo){
                                    Button {
                                        selectedAthlete = athlete
                                    } label: {
                                        Image(uiImage: athletePhoto)
                                            .resizable()
                                            .frame(width: 70, height: 70)
                                            .clipShape(Circle())
                                            .overlay {
                                                Circle()
                                                    .stroke(
                                                        selectedAthlete?.athleteid == athlete.athleteid ? Color.action : .clear,
                                                        lineWidth: 4
                                                    )
                                            }
                                            .overlay {
                                                Text("#\(athlete.shirtNumber)")
                                                    .font(FontesApp.callout)
                                                    .foregroundStyle(Color.white)
                                                    .padding()
                                                    .background(Color.cardBackground)
                                                    .clipShape(Circle())
                                                    .offset(x: 35, y: 40)
                                            }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }
                }
               
            }
            .padding()
            .glassEffect()
        }
    }
}
#Preview {
    AthletePicker(
        match: PreviewData.matches[0],
        selectedAthlete: .constant(PreviewData.athletes.first)
    )
    .modelContainer(previewContainer)
}
