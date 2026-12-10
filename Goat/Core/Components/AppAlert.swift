import SwiftUI

extension View {
    /// Apresenta um alerta com as ações e a mensagem associadas a um item.
    ///
    /// O alerta aparece quando `isPresented` é verdadeiro e `item` tem valor.
    /// O tom branco se aplica às ações comuns e de cancelamento apenas no alerta.
    /// As ações destrutivas mantêm a cor definida pelo sistema.
    ///
    /// - Parameters:
    ///   - title: Chave de localização do título do alerta.
    ///   - isPresented: Vínculo que controla a apresentação e volta a `false` ao dispensar o alerta.
    ///   - item: Dados fornecidos às ações e à mensagem durante a apresentação.
    ///   - actions: Constrói os botões que operam sobre o item.
    ///   - message: Constrói o texto explicativo a partir do mesmo item.
    /// - Returns: A visualização com o alerta configurado, preservando a cor dos demais controles.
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
