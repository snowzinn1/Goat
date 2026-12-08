//
//  Tips.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 27/11/26.
//
import TipKit
struct CourtTip: Tip{
    var title: Text = Text("Quadra tática")
    var message: Text? = Text("Toque no botão para ter acesso a quadra")
    var image: Image? = Image(systemName: "sportscourt.circle")
}
