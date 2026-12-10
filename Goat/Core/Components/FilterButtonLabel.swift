//
//  FilterButtonLabel.swift
//  Goat
//
//  Created by Andre on 09/12/26.
//

import SwiftUI

/// Rótulo visual padronizado em formato circular com efeito Liquid Glass para botões de filtro e ordenação.
///
/// Adapta dimensões e tamanho do ícone automaticamente entre layouts `.regular` (iPad) e `.compact` (iPhone),
/// garantindo consistência visual entre as telas de Times, Partidas, Atletas e Divisão Selecionada.
struct FilterButtonLabel: View {
    /// Nome do SF Symbol exibido no centro do botão. O padrão é `"arrow.up.arrow.down"`.
    var systemImage: String = "arrow.up.arrow.down"

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    private var isIPadLayout: Bool {
        horizontalSizeClass == .regular
    }

    private var buttonSize: CGFloat {
        isIPadLayout ? 44 : 40
    }

    var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: isIPadLayout ? 18 : 16, weight: .semibold))
            .foregroundStyle(.textPrimary)
            .frame(width: buttonSize, height: buttonSize)
            .glassEffect(.regular.interactive(), in: .circle)
            .contentShape(Circle())
    }
}

#Preview {
    HStack(spacing: 16) {
        FilterButtonLabel()
        FilterButtonLabel(systemImage: "line.3.horizontal.decrease")
    }
    .padding()
    .background(Color.background)
}
