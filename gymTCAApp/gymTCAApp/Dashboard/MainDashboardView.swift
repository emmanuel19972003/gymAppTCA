//
//  MainDashboard.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 29/07/25.
//

import SwiftUI
import ComposableArchitecture

struct MainDashboardView: View {
    var store: StoreOf<MainDashboardReducer>
    var body: some View {
        ZStack {
            ScrollView() {
                VStack(spacing: 20) {
                    DashBoardHeader(workoutCompleted: store.workoutCompleted, workoutRemaining: store.workoutRemaining, totalWorkouts: store.totalWorkouts)
                    DashboardTodayWorkout(todayWorkout: store.todayInfo, image: store.todayImage)
                    Spacer()
                }
                .padding(.horizontal, 16)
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
        .onAppear{
            store.send(.startLoading)
            store.send(.printSomeThing)
            print("Emma")
        }
        
    }
}

#Preview {
    MainDashboardView(store: Store(initialState: MainDashboardReducer.State(), reducer: {
        MainDashboardReducer()
    }))
}
