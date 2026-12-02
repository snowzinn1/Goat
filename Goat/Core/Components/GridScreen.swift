//
//  GridScreen.swift
//  Goat
//
//  Created by Rebeca Emanuela Calmon de Andrade Alves on 02/12/26.
//


import SwiftUI

struct GridScreen {
    static func gridScreen(colunasIPad: Int, colunasIPhone: Int, espacamento: CGFloat = 24, horizontalSizeClass: UserInterfaceSizeClass?) -> [GridItem] {
        let count = (horizontalSizeClass == .regular) ? colunasIPad : colunasIPhone
        return Array(repeating: GridItem(.flexible(), spacing: espacamento), count: count)
    }
}
