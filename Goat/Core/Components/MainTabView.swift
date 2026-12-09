//
//  components.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 27/11/26.
//

import SwiftData
import SwiftUI



/// Estrutura raiz de navegação por abas (`TabView`) do aplicativo.
///
/// `MainTabView` organiza o acesso às quatro áreas centrais do sistema:
/// - **Times** (`TeamsScreen`): gerenciamento de equipes e divisões.
/// - **Partidas** (`Partida`): acompanhamento de jogos futuros e encerrados.
/// - **Atletas** (`AthleteView`): visualização de elenco e métricas individuais.
/// - **Quadro** (`DrawingCanvasView`): prancheta tática interativa.
///
/// ### Exemplo de uso
/// ```swift
/// @main
/// struct GoatApp: App {
///     var body: some Scene {
///         WindowGroup {
///             MainTabView()
///         }
///     }
/// }
/// ```
struct MainTabView: View {

    var body: some View {
        TabView {
            Tab {
                TeamsScreen()
            } label: {
                Text("Times")
            }

            Tab {
                Partida()
            } label: {
                Text("Partidas")
            }

            Tab {
                AthleteView()
            } label: {
                Text("Atletas")
            }

            Tab {
                DrawingCanvasView()
            } label: {
                Text("Quadro")
            }
        }
        .tint(Color(.action))
    }
}

#Preview {
    MainTabView()
        .modelContainer(previewContainer)
}
