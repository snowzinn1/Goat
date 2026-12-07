//
//  components.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 27/11/26.
//

import SwiftData
import SwiftUI

/// Identificadores das abas de navegação principal do aplicativo.
enum AppTab: Hashable {
    /// Aba de gerenciamento de times e divisões.
    case teams
    /// Aba de gerenciamento de treinos.
    case workouts
    /// Aba de listagem e criação de partidas.
    case matches
    /// Aba de consulta e estatísticas de atletas.
    case athlete
}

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
    /// Aba atualmente selecionada pelo usuário. O padrão inicial é ``AppTab/teams``.
    @State private var selectedTab: AppTab = .teams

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
    }
}

#Preview {
    MainTabView()
        .modelContainer(previewContainer)
}
