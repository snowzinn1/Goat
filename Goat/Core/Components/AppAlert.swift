import SwiftUI

extension View {
    func appAlert<Item, Actions: View, Message: View>(
        _ title: LocalizedStringKey,
        isPresented: Binding<Bool>,
        presenting item: Item?,
        @ViewBuilder actions: @escaping (Item) -> Actions,
        @ViewBuilder message: @escaping (Item) -> Message
    ) -> some View {
        // O alerta nativo herda a cor da view que o apresenta.
        // Isolamos essa cor para não alterar os controles da tela.
        background {
            Color.clear
                .frame(width: 0, height: 0)
                .alert(title, isPresented: isPresented, presenting: item, actions: actions, message: message)
                .tint(.white)
        }
    }
}
