//
//  SkillSelector.swift
//  Goat
//
//  Created by Andre on 04/12/26.
//
import SwiftData
import SwiftUI

/// Painel interativo para registro e ajuste dos fundamentos (``Skills``) de um atleta em uma partida.
///
/// Exibe a identificação do jogador e controles de adição/subtração para cada habilidade em
/// ``AthleteMatches``, bloqueando edições automaticamente quando o status da partida é ``Status/closed``.
struct SkillSelector: View {
    /// Registro vinculável (`@Bindable`) de estatísticas do atleta na partida atual.
    @Bindable var skillAthlete: AthleteMatches

    var body: some View {
        VStack(alignment:.leading,spacing: 12) {
            if let photo = skillAthlete.athlete.athletePhoto{
                if let img = UIImage(data: photo){
                    HStack{
                        Image(uiImage: img)
                            .resizable()
                            .frame(width: 70,height: 70)
                            .clipShape(Circle())
                        VStack{
                            Text(skillAthlete.athlete.athleteName)
                            Text("#\(skillAthlete.athlete.shirtNumber) · \(skillAthlete.athlete.athletePosition.rawValue)")
                        }
                    }
                }
            }
            
            ForEach(Skills.allCases, id: \.self) { skill in
                let currentValue = Int(skillAthlete.skills[skill, default: 0])
                HStack {
                    Text(skill.rawValue)
                    Spacer()
                    HStack (spacing: 70){
                        Button {
                            updateSkill(skill, by: -1)
                        } label: {
                            Circle()
                                .tint(Color.gray)
                                .overlay(alignment:.center){
                                    Image(systemName: "minus")
                                        .foregroundStyle(Color.white)
                                }
                            
                        }
                        .disabled(skillAthlete.matches.status == .closed)
                        Text("\(currentValue)")
                            .font(FontesApp.metricSmall)
                        Button {
                            updateSkill(skill, by: 1)
                        } label: {
                            Circle()
                                .tint(Color.action)
                                .overlay(alignment:.center){
                                    Image(systemName: "plus")
                                        .foregroundStyle(Color.white)
                                }
                        }
                        .disabled(skillAthlete.matches.status == .closed)
                    }
                }
                .padding()
                .background(Color.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
        }
    }

    private func updateSkill(_ skill: Skills, by delta: Double) {
        var updatedSkills = skillAthlete.skills
        let newValue = max(0, (updatedSkills[skill] ?? 0) + delta)
        updatedSkills[skill] = newValue
        skillAthlete.skills = updatedSkills
    }
}

#Preview {
    SkillSelector(skillAthlete: PreviewData.athleteMatches[0])
        .padding()
        .modelContainer(previewContainer)
}
