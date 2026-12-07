//
//  WorkoutsView.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 29/11/26.
//

import SwiftUI
import SwiftData

/// Tela de acompanhamento e gerenciamento das sessões de treino (``Workouts``).
///
/// Exibe os treinos filtrados por ``Status`` e ordenados conforme ``WorkoutsViewModel``,
/// apresentando grade adaptativa de cartões ``CardWorkout``, estado vazio orientativo
/// e abertura do formulário ``AddWorkoutSheet``.
struct WorkoutsView: View {

    @Query private var workouts: [Workouts]
    @State private var viewModel = WorkoutsViewModel()
    @State private var isShowingAddSheet = false

    var body: some View {
        let items = viewModel.filteredWorkouts(from: workouts)

        ZStack {
            Color(.background)
                .ignoresSafeArea()
            VStack {
                header

                Spacer()

                if items.isEmpty {
                    emptyCard
                } else {
                    ScrollView {
                        LazyVGrid(
                            columns: [GridItem(.adaptive(minimum: 240), spacing: 24)],
                            spacing: 24
                        ) {
                            ForEach(items) { workout in
                                CardWorkout(workout: workout)
                            }
                        }
                    }
                }

                Spacer()

                statusPicker
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 24)
        }
        .sheet(isPresented: $isShowingAddSheet) {
            AddWorkoutSheet()
        }
    }

    private var header: some View {
        HStack(spacing: 12) {
            Text("Treinos")
                .font(FontesApp.title1)

            Spacer()

            if !workouts.isEmpty {
                sortMenu
            }

            ComponentButton(
                textButton: "Adicionar treino",
                action: { isShowingAddSheet = true },
                iconeButton: "plus"
            )
            .frame(width: 200)
        }
    }

    private var sortMenu: some View {
        Menu {
            Section("Ordenar por") {
                Picker("Ordenar por", selection: $viewModel.sortOrder) {
                    ForEach(WorkoutsViewModel.SortOrder.allCases) { order in
                        Text(order.rawValue).tag(order)
                    }
                }
            }
        } label: {
            Image(systemName: "arrow.up.and.down.text.horizontal")
                .foregroundStyle(.textPrimary)
                .frame(width: 44, height: 44)
                .background(.surface, in: Circle())
        }
    }

    private var emptyCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "basketball.fill")
                .font(.system(size: 28))

            Text(viewModel.emptyTitle)
                .font(FontesApp.title1)

            Text("Os treinos em andamento aparecerão aqui. Crie um treino para começar.")
                .font(FontesApp.callout)
                .foregroundStyle(.textPrimary)

            ComponentButton(
                textButton: "Adicionar treino",
                action: { isShowingAddSheet = true },
                iconeButton: "plus"
            )
        }
        .padding(24)
        .frame(width: 560)
        .background(.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private var statusPicker: some View {
        Picker("Status", selection: $viewModel.selectedStatus) {
            ForEach(Status.allCases, id: \.self) { status in
                Text(status.rawValue).tag(status)
            }
        }
        .pickerStyle(.segmented)
        .frame(width: 320)
    }
}

#Preview {
    WorkoutsView()
        .modelContainer(previewContainer)
}
