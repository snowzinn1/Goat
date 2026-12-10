import SwiftUI
import Playgrounds
import SwiftData
/// Visualização raiz da janela principal do aplicativo, responsável por hospedar ``MainTabView``.
struct ContentView: View {
    var body: some View {
      MainTabView()
    }
}

#Preview {
    ContentView()
        .modelContainer(previewContainer)
}


