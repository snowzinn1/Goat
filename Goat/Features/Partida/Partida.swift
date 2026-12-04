import SwiftUI
import SwiftData

struct Partida: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var selection : Status = .future
    private var matchesService = MatchesService()
    @Query(sort: \Matches.date) var matches: [Matches]
    @State private var sheetOpen = false
    @State private var matchToDelete: Matches? = nil
    @State private var sheetEdit : Matches? = nil
    @State private var showAlert = false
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
                                        .contextMenu{
                                            Button(role:.destructive){
                                                matchToDelete = partida
                                                showAlert.toggle()
                                            }label: {
                                                    Label("Deletar", systemImage: "trash.fill")
                                                }
                                            Button(role:.confirm){
                                               sheetEdit = partida
                                            }label: {
                                                HStack{
                                                    Image(systemName: "pencil")
                                                    Text("Editar partida")
                                                }
                                            }
                                            }
                                            
                                        }
                                }
                               
                            }
                            .padding(16)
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
        }
        .sheet(item: $sheetEdit) {partida in
            CriarPartida(match: partida)
        }
        .alert(
            "Apagar partida?",
            isPresented: $showAlert,
            presenting: matchToDelete
        ) { partida in
            Button("Voltar", role: .cancel) {}
            Button("Apagar", role: .destructive) {
                context.delete(partida)
            }
        } message: { partida in
            Text("Tem certeza que deseja apagar a partida contra \(partida.opponentTeam)?")
        }
            }
          
          
            
    }
    


#Preview {
    Partida()
}
