import SwiftUI
import SwiftData

struct Partida: View {
    @State private var selection : Status = .future
    @Query(sort: \Matches.date) var matches: [Matches]
    @State private var sheetOpen = false
    private var partidasFilter: [Matches] {
        matches.filter { $0.status == selection }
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
        ZStack{
            Color.background
                .ignoresSafeArea()
            VStack(alignment: .center){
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
               Spacer()
                    if matches.count == 0{
                        CardMatchNotExist(cardTitle: "Nenhuma partida Ativa", cardDescription: "As partidas em andamento aparecerão aqui. Crie uma partida para começar", cardButtonName: "Adicionar Partida", action:{
                            sheetOpen = true
                        })
                    }else{
                        ScrollView{
                            LazyVGrid(columns: isIpadLayout ? columns : columnsIphone, spacing: 16) {
                                ForEach(partidasFilter) { partida in
                                    CardMatch(match: partida)
                                }
                            }
                            .padding(16)
                        }
                    }
                Spacer()
                    Picker("Status das Partidas", selection: $selection) {
                        ForEach(Status.allCases, id: \.self) { status in
                            Text(status.rawValue).tag(status)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 16)
                }
            
            }
            .padding(.horizontal,16)
            .sheet(isPresented: $sheetOpen) {
                CriarPartida()
            }}
    }


#Preview {
    Partida()
}
