import SwiftUI
import SwiftData

struct Partida: View {
    @State private var selection : Status = .future
    @State private var itens: [Matches] = PartidasMock.partidoes
    @State private var sheetOpen = false
    private var partidasFilter: [Matches] {
        itens.filter { $0.status == selection }
    }
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    private let columns = [
        GridItem(.flexible(), spacing: 24),
        GridItem(.flexible(), spacing: 24)
    ]
    private let columnsIphone = [
        GridItem(.flexible(), spacing: 16),
    ]

    private var isIpadLayout: Bool{
        horizontalSizeClass == .regular
    }
    
    var body: some View {
        VStack(alignment: .leading,spacing: 0){
            HStack{
                Text("Partidas")
                    .font(FontesApp.largeTitle)
                    .padding(.leading,16)
                Spacer()
                ComponentButton(textButton: "Criar Partida") {
                    sheetOpen.toggle()
                }
                .frame(width: 200)
            }
    
            LazyVGrid(columns: isIpadLayout ? columns : columnsIphone, spacing: 16) {
                ForEach(partidasFilter) { partida in
                    CardMatch(match: partida)
                }
            }
            .padding(16)
            Picker("Status das Partidas", selection: $selection) {
                ForEach(Status.allCases, id: \.self) { status in
                    Text(status.rawValue).tag(status)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 16)
        }
        .padding(.horizontal,16)
        .sheet(isPresented: $sheetOpen) {
//            CriarPartida()
        }
    }
}

enum PartidasMock {
    static var partidoes: [Matches] {
        let teamMock = Team(teamName: "Kapiva", teamDivision: [])
        let divisionMock = Division(name: .sub12, category: .female)

        return [
            Matches(team: teamMock, opponentTeam: "DeAnas", championship: "Apple Baska", date: Date(), division: divisionMock, status: .future),
            Matches(team: teamMock, opponentTeam: "Unicórnios", championship: "Apple Baska", date: Date(), division: divisionMock, status: .future),
            Matches(team: teamMock, opponentTeam: "Falcões", championship: "Apple Baska", date: Date(), division: divisionMock, status: .future),
            Matches(team: teamMock, opponentTeam: "Falcões", championship: "Apple Baska", date: Date(), division: divisionMock, status: .closed)
        ]
    }
}

#Preview {
    Partida()
}
