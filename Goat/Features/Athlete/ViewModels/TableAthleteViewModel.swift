//
//  TableAthleteViewModel.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 02/12/26.
//

import Foundation

/// ViewModel responsável pelos cálculos estatísticos, filtragem, ordenação e dimensionamento da tabela de atletas.
///
/// Processa os registros de ``AthleteMatches`` para calcular médias por partida de cada fundamento (``Skills``),
/// aplica filtros de divisão, ordena atletas com desempate alfabético e formata valores para exibição na interface.
///
/// ### Exemplo de uso
/// ```swift
/// let tableVM = TableAthleteViewModel()
/// let stats = tableVM.calculateStatistics(athleteMatches: matches)
/// let filtrados = tableVM.filteredAthletes(athletes: atletas, division: divisaoSelecionada)
/// let ordenados = tableVM.sortedAthletes(
///     filtrados,
///     statistics: stats,
///     metric: .points,
///     order: .descending,
///     nameOrder: .az
/// )
/// ```
///
/// ## Topics
///
/// ### Estatísticas e Formatação
/// - ``calculateStatistics(athleteMatches:)``
/// - ``formattedValue(for:skill:in:)``
///
/// ### Filtragem e Ordenação
/// - ``filteredAthletes(athletes:division:)``
/// - ``sortedAthletes(_:statistics:metric:order:nameOrder:)``
///
/// ### Layout
/// - ``tableHeight(athleteCount:maximumHeight:)``
struct TableAthleteViewModel {

    /// Calcula a média por partida de cada habilidade (``Skills``) agrupada pelo identificador único (`UUID`) de cada atleta.
    ///
    /// Cada registro do atleta entra no divisor, mesmo quando não contém o fundamento.
    /// Por exemplo, dez pontos em um registro e nenhum no seguinte resultam em média de cinco.
    ///
    /// - Parameter athleteMatches: Lista de desempenhos individuais por partida (``AthleteMatches``).
    /// - Returns: Um dicionário que mapeia o `athleteid` de cada atleta para suas médias por habilidade.
    func calculateStatistics(
        athleteMatches: [AthleteMatches]
    ) -> [UUID: [Skills: Double]] {

        var statistics: [UUID: [Skills: Double]] = [:]
        var matchesCount: [UUID: Int] = [:]

        for athleteMatch in athleteMatches {

            let athleteID = athleteMatch.athlete.athleteid

            matchesCount[athleteID, default: 0] += 1

            for (skill, value) in athleteMatch.skills {
                statistics[athleteID, default: [:]][skill, default: 0] += value
            }
        }

        for (athleteID, skills) in statistics {

            guard let totalMatches = matchesCount[athleteID],
                  totalMatches > 0 else {
                continue
            }

            for (skill, totalValue) in skills {
                statistics[athleteID]?[skill] = totalValue / Double(totalMatches)
            }
        }

        return statistics
    }

    /// Filtra uma coleção de atletas pela divisão informada.
    ///
    /// - Parameters:
    ///   - athletes: Lista completa de atletas disponíveis.
    ///   - division: Divisão pela qual filtrar. Quando `nil`, retorna todos os atletas sem filtro.
    /// - Returns: Array de ``Athlete`` pertencentes à divisão especificada (ou a lista original caso `division` seja `nil`).
    func filteredAthletes(
        athletes: [Athlete],
        division: Division?
    ) -> [Athlete] {

        guard let division else {
            return athletes
        }

        return athletes.filter {
            $0.division.id == division.id
        }
    }

    /// Ordena uma lista de atletas pela métrica estatística escolhida, utilizando o nome como critério de desempate.
    ///
    /// - Parameters:
    ///   - athletes: Lista de atletas a ser ordenada.
    ///   - statistics: Médias de ``calculateStatistics(athleteMatches:)``. Uma métrica ausente vale zero.
    ///   - metric: Fundamento (``Skills``) utilizado como critério primário de ordenação.
    ///   - order: Direção numérica (``AthleteViewModel/SortOrder/ascending`` ou ``AthleteViewModel/SortOrder/descending``).
    ///   - nameOrder: Ordem alfabética aplicada em caso de empate numérico na métrica.
    /// - Returns: Novo array de ``Athlete`` ordenado conforme os critérios especificados.
    func sortedAthletes(
        _ athletes: [Athlete],
        statistics: [UUID: [Skills: Double]],
        metric: Skills,
        order: AthleteViewModel.SortOrder,
        nameOrder: AthleteViewModel.SortNameAthlete
    ) -> [Athlete] {

        athletes.sorted { first, second in

            let firstValue = statistics[first.athleteid]?[metric] ?? 0
            let secondValue = statistics[second.athleteid]?[metric] ?? 0

            if firstValue == secondValue {

                let comparison = first.athleteName.localizedCompare(second.athleteName)

                return nameOrder == .az
                    ? comparison == .orderedAscending
                    : comparison == .orderedDescending
            }

            return order == .ascending
                ? firstValue < secondValue
                : firstValue > secondValue
        }
    }

    /// Formata o valor médio de uma estatística de um atleta com uma casa decimal.
    ///
    /// - Parameters:
    ///   - athlete: Atleta cujo valor estatístico será consultado.
    ///   - skill: Fundamento (``Skills``) a ser formatado.
    ///   - statistics: Dicionário de médias por atleta. Caso não haja registro, utiliza `0`.
    /// - Returns: String numérica formatada com uma casa decimal (por exemplo, `"12.5"`).
    func formattedValue(
        for athlete: Athlete,
        skill: Skills,
        in statistics: [UUID: [Skills: Double]]
    ) -> String {

        let number = statistics[athlete.athleteid]?[skill] ?? 0

        return String(format: "%.1f", number)
    }

    /// Calcula a altura total ideal da tabela com base na quantidade de atletas, respeitando um limite máximo.
    ///
    /// Considera `50pt` para o cabeçalho e `75pt` por linha de atleta, retornando `0` quando a lista está vazia.
    ///
    /// - Parameters:
    ///   - athleteCount: Quantidade de atletas exibidos na tabela.
    ///   - maximumHeight: Altura máxima permitida em pontos. O padrão é `500`.
    /// - Returns: Altura calculada para o contêiner da tabela em pontos (`CGFloat`).
    func tableHeight(
        athleteCount: Int,
        maximumHeight: CGFloat = 500
    ) -> CGFloat {

        guard athleteCount > 0 else {
            return 0
        }

        let headerHeight: CGFloat = 50
        let rowHeight: CGFloat = 75

        return min(
            headerHeight + CGFloat(athleteCount) * rowHeight,
            maximumHeight
        )
    }
}
