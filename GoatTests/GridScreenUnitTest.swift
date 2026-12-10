//
//  GridScreenUnitTest.swift
//  GoatTests
//
//  Created by Andre on 08/12/26.
//

import SwiftUI
import Testing
@testable import Goat

@MainActor
struct GridScreenUnitTest {

    @Test func testGridScreenColumnCountAndSpacing() {
        // 1. Layout regular (iPad): deve utilizar colunasIPad e o espaçamento informado
        let colunasRegular = GridScreen.gridScreen(
            colunasIPad: 4,
            colunasIPhone: 2,
            espacamento: 32,
            horizontalSizeClass: .regular
        )
        #expect(colunasRegular.count == 4)
        #expect(colunasRegular.allSatisfy { $0.spacing == 32 })

        // 2. Layout compacto (iPhone): deve utilizar colunasIPhone e o espaçamento padrão (24)
        let colunasCompacto = GridScreen.gridScreen(
            colunasIPad: 4,
            colunasIPhone: 2,
            horizontalSizeClass: .compact
        )
        #expect(colunasCompacto.count == 2)
        #expect(colunasCompacto.allSatisfy { $0.spacing == 24 })

        // 3. Classe de tamanho horizontal indefinida (nil): deve assumir o fallback de colunasIPhone
        let colunasNil = GridScreen.gridScreen(
            colunasIPad: 3,
            colunasIPhone: 1,
            espacamento: 16,
            horizontalSizeClass: nil
        )
        #expect(colunasNil.count == 1)
        #expect(colunasNil.first?.spacing == 16)
    }
}
