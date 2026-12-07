# ``Goat``

Aplicativo de gestão esportiva para equipes de basquete, acompanhamento estatístico de partidas, controle de divisões e prancheta tática interativa.

## Overview

O **Goat** centraliza a rotina técnica de comissões e treinadores de basquete em dispositivos iPhone e iPad, combinando persistência local em **SwiftData**, interface responsiva em **SwiftUI** e desenho tático sobre a quadra com **PencilKit**.

A arquitetura do projeto está organizada em três blocos principais:

- **App**: inicialização do `ModelContainer`, recuperação resiliente de armazenamento e navegação raiz por abas (``MainTabView``).
- **Core**: modelos persistentes (`@Model`), enumerações de domínio, camada de serviços de dados, sistema tipográfico (``FontesApp``) e componentes visuais reutilizáveis.
- **Features**: módulos funcionais independentes organizados em *Views*, *Components*, *Sheets* e *ViewModels* observáveis (`@Observable`).

## Topics

### App e Navegação Principal
- ``MyApp``
- ``ContentView``
- ``MainTabView``
- ``AppTab``

### Modelos de Dados (SwiftData)
- ``Team``
- ``Division``
- ``Athlete``
- ``Matches``
- ``AthleteMatches``
- ``Workouts``

### Enumerações de Domínio
- ``Positions``
- ``Skills``
- ``DivisionsName``
- ``CategoryName``
- ``Status``

### Serviços de Persistência
- ``TeamService``
- ``DivisionServices``
- ``AthleteServices``
- ``MatchesService``
- ``WorkoutsService``

### Design System e Componentes Base
- ``FontesApp``
- ``ComponentButton``
- ``CustomPicker``
- ``BannerTeam``
- ``GridScreen``
- ``SheetAddAthlete``
- ``SheetAddAthleteViewModel``

### Times e Divisões
- ``TeamsScreen``
- ``TeamsViewModel``
- ``TeamCard``
- ``AddTeamSheet``
- ``AddTeamViewModel``
- ``DivisionView``
- ``SubCard``
- ``SheetDivision``
- ``SheetDivisionViewModel``
- ``SelectedDivisionScreen``
- ``SelectedDivisionViewModel``
- ``AthleteCard``

### Partidas e Coleta de Estatísticas
- ``Partida``
- ``SearchBarView``
- ``CardMatch``
- ``returnDate(in:)``
- ``CardMatchNotExist``
- ``CriarPartida``
- ``SelectedMatchView``
- ``AthletePicker``
- ``SkillSelector``

### Atletas e Desempenho
- ``AthleteView``
- ``AthleteViewModel``
- ``SelectTeamButton``
- ``TableAthlete``
- ``TableAthleteViewModel``

### Quadro Tático (Canvas)
- ``DrawingCanvasView``
- ``CanvasView``
- ``CanvasViewModel``
- ``CourtToken``
- ``PositionToken``
- ``BarAddToken``
- ``AnimatedTrashIcon``

### Treinos
- ``WorkoutsView``
- ``WorkoutsViewModel``
- ``CardWorkout``
- ``AddWorkoutSheet``

### Suporte a Previews
- ``PreviewData``
- ``previewContainer``
