//
//  MainDashboard.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 29/07/25.
//

import SwiftUI
import ComposableArchitecture

struct MainDashboardView: View {
    @Bindable var store: StoreOf<MainDashboardReducer>
    var body: some View {
        NavigationStack(path: $store.scope(state: \.path, action: \.path)) {
            ZStack {
                VStack() {
                    Text("Dashboard")
                        .foregroundStyle(.white)
                        .font(.title3)
                    ScrollView {
                        VStack(spacing: 20) {
                            DashBoardHeader(workoutCompleted: store.workoutCompleted, workoutRemaining: store.workoutRemaining, totalWorkouts: store.totalWorkouts)
                            NavigationLink(state: WorkoutDetailsFeature.State.init(image: store.todayImage ?? UIImage(), todayWorkout: store.todayInfo)) {
                                DashboardTodayWorkout(todayWorkout: store.todayInfo, image: store.todayImage)
                            }
                            DashboardWorkoutLogCell(workoutLogData: store.workoutLog) { url in
                                print(url)
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 16)
                    }
                }
                if store.showError {
                    ErrorView(title: "Some thing when wrong", type: .warning) {
                        store.send(.hideError)
                    }
                }
                if store.isLoading {
                    ProgressView()
                }
            }
            .background(.appBackground)
        } destination: { store in
            WorkoutDetailsView(store: store)
            
        }
        .onAppear{
            store.send(.startLoading)
        }
    }
}

#Preview {
    MainDashboardView(store: Store(initialState: MainDashboardReducer.State(), reducer: {
        MainDashboardReducer()
    }))
}
