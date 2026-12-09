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
    
    var options: [any TipOption] {
        Tip.MaxDisplayCount(1)
    }
}

    struct TeamsButtonTip: Tip{
    var title: Text = Text("Adicionar Time")
    var message: Text? = Text("Toque no botão para adicionar um time")
    var image: Image? = Image(systemName: "person.3.fill")
    
    var options: [any TipOption] {
        Tip.MaxDisplayCount(1)
    }
}

    struct TeamsOrderTip: Tip{
    var title: Text = Text("Ordenar Times")
    var message: Text? = Text("Toque no botão para ordenar times")
    var image: Image? = Image(systemName: "arrow.up.arrow.down")
    
    var options: [any TipOption] {
        Tip.MaxDisplayCount(1)
    }
}
    struct PartidasOrderFilterTip: Tip{
    var title: Text = Text("Ordenar e filtras partidas")
    var message: Text? = Text("Toque no botão para ordenar e filtrar os times")
    var image: Image? = Image(systemName: "line.3.horizontal.decrease")
    
    var options: [any TipOption] {
        Tip.MaxDisplayCount(1)
    }
}
    struct PartidasButtonTip: Tip{
    var title: Text = Text("Adicionar Partida")
    var message: Text? = Text("Toque no botão para adicionar partida")
    var image: Image? = Image(systemName: "flag.2.crossed.fill")
    
    var options: [any TipOption] {
        Tip.MaxDisplayCount(1)
    }
}
    struct PartidasPickerStatusTip:Tip{
    var title: Text = Text("Filtrar Status")
    var message: Text? = Text("Aqui você vê as partidas que irão acontecer e as que ja aconteceram")
    var image: Image? = Image(systemName: "flag.pattern.checkered")
    
    var options: [any TipOption] {
        Tip.MaxDisplayCount(1)
    }
}
    struct AtletasOrderFilterTip: Tip{
    var title: Text = Text("Ordenar e filtras atletas")
    var message: Text? = Text("Toque no botão para ordenar e filtrar os atletas")
    var image: Image? = Image(systemName: "line.3.horizontal.decrease")
    
    var options: [any TipOption] {
        Tip.MaxDisplayCount(1)
    }
}
struct AtletasButtonTip: Tip{
    var title: Text = Text("Adicionar atletas")
    var message: Text? = Text("Toque no botão para adicionar atletas")
    var image: Image? = Image(systemName: "person.fill")
    
    var options: [any TipOption] {
        Tip.MaxDisplayCount(1)
    }
}
    struct CanvasQuadraTip: Tip{
        var title: Text = Text("Adicionar atletas a quadra")
        var message: Text? = Text("Toque no botão para adicionar atletas a quadra")
        var image: Image? = Image(systemName: "person.fill")

        var options: [any TipOption] {
            Tip.MaxDisplayCount(1)
        }
    }
    struct CanvasQuadraRemoverTip: Tip{
        var title: Text = Text("Deletar atletas")
        var message: Text? = Text("Toque no botão para remover atletas da quadra")
        var image: Image? = Image(systemName: "trash.fill")

        var options: [any TipOption] {
            Tip.MaxDisplayCount(1)
    }
}

