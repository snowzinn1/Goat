//
//  components.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 27/11/26.
//

import SwiftData
import SwiftUI
#if canImport(UIKit)
import UIKit
#endif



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
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    /// Configura a cor de destaque das barras de abas do UIKit no iOS.
    init() {
#if os(iOS)
        UITabBar.appearance().tintColor = UIColor(.action)
#endif
    }
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
                   IPadTabView()
               } else {
                   IphoneTabView()
               }
    }
    
    
    struct IphoneTabView:View {
        @Environment(\.horizontalSizeClass) private var horizontalSizeClass

        var body: some View {
            TabView {
                Tab("Times",systemImage: "basketball.fill"){
                    TeamsScreen()
                }
                Tab("Partidas",systemImage: "trophy.fill"){
                    Partida()
                }
                Tab("Atletas",systemImage: "person.2.fill"){
                    AthleteView()
                }
                Tab("Quadro",systemImage: "sportscourt.fill"){
                    DrawingCanvasView()
                }
            }
            .tint(horizontalSizeClass == .regular ? Color(.action) : nil)
        }
    }
    
    struct IPadTabView:View{
        @Environment(\.horizontalSizeClass) private var horizontalSizeClass
        var body: some View{
            TabView {
                Tab {
                    TeamsScreen()
                        .tint(.accentColor)
                } label: {
                    Text("Times")
                }
                
                Tab {
                    Partida()
                        .tint(.accentColor)
                } label: {
                    Text("Partidas")
                }
                
                Tab {
                    AthleteView()
                        .tint(.accentColor)
                } label: {
                    Text("Atletas")
                }
                
                Tab {
                    DrawingCanvasView()
                        .tint(.accentColor)
                } label: {
                    Text("Quadro")
                }
            }
            .tint(horizontalSizeClass == .regular ? Color(.action) : nil)
        }
    }
}
#Preview {
    MainTabView()
        .modelContainer(previewContainer)
}
