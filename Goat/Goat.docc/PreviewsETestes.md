# Pré-visualizações e testes com dados em memória

Use os dados de exemplo para explorar uma tela e um contêiner isolado para verificar alterações no SwiftData.

## Abrir uma tela com dados de exemplo

``previewContainer`` reúne os objetos de ``PreviewData`` em memória. Para visualizar uma partida com os atletas da divisão correta, passe à tela uma das partidas que já pertencem a esse contêiner.

```swift
#Preview {
    NavigationStack {
        SelectedMatchView(match: PreviewData.matches[0])
    }
    .modelContainer(previewContainer)
}
```

A primeira partida usa a divisão sub-12. Para visualizar uma partida encerrada da divisão sub-15, use `PreviewData.matches[2]`. Como as pré-visualizações compartilham instâncias estáticas, edições podem aparecer em outras telas durante a mesma sessão.

## Verificar uma alteração no SwiftData

No alvo `GoatTests`, crie um contêiner por teste. Assim, os resultados de uma consulta dependem apenas dos objetos inseridos naquele teste. O exemplo usa Swift Testing e o contexto principal do SwiftData.

```swift
import SwiftData
import Testing
@testable import Goat

@MainActor
@Test func salvaTimeComDivisao() throws {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try ModelContainer(
        for: Team.self, Division.self, Athlete.self, Matches.self, AthleteMatches.self,
        configurations: config
    )
    let context = container.mainContext
    let division = Division(name: .sub15, category: .female)
    let team = Team(teamName: "Basquete", teamDivision: [division])
    context.insert(team)
    try context.save()

    let teams = try context.fetch(FetchDescriptor<Team>())
    #expect(teams.count == 1)
    #expect(teams.first?.teamDivision.first?.id == division.id)
}
```

## Localizar testes relacionados

- Para verificar o que acontece com as estatísticas ao excluir uma partida, consulte `MatchesServiceUnitTest.testDeleteMatchRemovesRelatedRecords()`.
- Para conferir as médias por fundamento e o desempate na ordenação, consulte `TableAthleteViewModelUnitTest`.
- Para verificar a remoção de peças na prancheta, consulte `CanvasViewModelUnitTest.testClearTokens()`. A lista de peças só é esvaziada ao concluir a animação de descarte.
