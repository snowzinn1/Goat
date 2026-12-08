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

struct TeamsButtonTip: Tip{
    var title: Text = Text("Adicionar Time")
    var message: Text? = Text("Toque no botão para adicionar um time")
    var image: Image? = Image(systemName: "person.3.fill")
}

struct TeamsOrderTip: Tip{
    var title: Text = Text("Ordenar Times")
    var message: Text? = Text("Toque no botão para ordenar times")
    var image: Image? = Image(systemName: "arrow.up.arrow.down")
}
struct PartidasOrderFilterTip: Tip{
    var title: Text = Text("Ordenar e filtras partidas")
    var message: Text? = Text("Toque no botão para ordenar e filtrar os times")
    var image: Image? = Image(systemName: "line.3.horizontal.decrease")
}
struct PartidasButtonTip: Tip{
    var title: Text = Text("Adicionar Partida")
    var message: Text? = Text("Toque no botão para adicionar partida")
    var image: Image? = Image(systemName: "flag.2.crossed.fill")
}
struct PartidasPickerStatusTip:Tip{
    var title: Text = Text("Filtrar Status")
    var message: Text? = Text("Aqui você vê as partidas que irão acontecer e as que ja aconteceram")
    var image: Image? = Image(systemName: "flag.pattern.checkered")
}
struct AtletasOrderFilterTip: Tip{
    var title: Text = Text("Ordenar e filtras atletas")
    var message: Text? = Text("Toque no botão para ordenar e filtrar os atletas")
    var image: Image? = Image(systemName: "line.3.horizontal.decrease")
}
struct AtletasButtonTip: Tip{
    var title: Text = Text("Adicionar atletas")
    var message: Text? = Text("Toque no botão para adicionar atletas")
    var image: Image? = Image(systemName: "person.fill")
}
