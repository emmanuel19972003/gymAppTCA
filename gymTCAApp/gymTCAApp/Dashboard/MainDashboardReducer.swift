//
//  MainDashboardReducer.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 31/07/25.
//

import ComposableArchitecture
import SwiftUI

@Reducer
struct MainDashboardReducer {
    
    @ObservableState
    struct State: Equatable {
        var isLoading = false
        var workoutCompleted: String = ""
        var workoutRemaining: String = ""
        var totalWorkouts: String = ""
        var showError: Bool = false
        var todayInfo: TodayWorkouts? = nil
        var todayImage: UIImage? = nil
        var path = StackState<WorkoutDetailsFeature.State>()
        var workoutLog: [WorkoutLogEntity] = []
    }
    
    @Dependency(\.dashboardData) var dashboardData
    
    enum Action {
        case startLoading
        case finishLoading(DashboardData)
        case showError
        case printSomeThing
        case hideError
        case updateImage(UIImage)
        case path(StackActionOf<WorkoutDetailsFeature>)
    }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .startLoading:
                state.isLoading = true
                return .run { send in
                    do {
                        let data = try await dashboardData.fetch()
                        await send(.finishLoading(data.dashboardData!))
                    } catch {
                        await send(.showError)
                    }
                }
            case let .finishLoading(data):
                state.isLoading = false
                guard let completed = data.completedWorkouts,
                      let remaining = data.remainingWorkouts,
                      let totalWorkouts = data.totalWorkouts else {
                    return .run { send in
                        await send(.showError)
                    }
                }
                state.workoutCompleted = completed
                state.workoutRemaining = remaining
                state.totalWorkouts = totalWorkouts
                state.workoutLog = setWorkoutLogs(workoutLogs: data.workoutLog)
                
                
                return setWorkout(state: &state, data: data)
            case .showError:
                state.showError = true
                return .none
            case .hideError:
                state.showError = false
                return .run { send in
                    await send(.startLoading)
                }
            case let .updateImage(image):
                state.todayImage = image
                return .none
            case .printSomeThing:
                print("si wenas")
                return .none
            case .path:
                return .none
            }
            
        }
        .forEach(\.path, action: \.path) {
            WorkoutDetailsFeature()
        }
    }
    
    func setWorkoutLogs(workoutLogs: [WorkoutLogResponse]?) -> [WorkoutLogEntity] {
        guard let logs = workoutLogs else {return []}
        let fixWorkout = logs.map {
            $0.workoutIdentifiable()
        }
        return fixWorkout
    }
    
    func setWorkout(state: inout MainDashboardReducer.State, data: DashboardData) ->  Effect<MainDashboardReducer.Action>{
        if let todayTitle = data.todayWorkouts?.title,
           let todayDescription = data.todayWorkouts?.description,
           let todayId = data.todayWorkouts?.workoutID,
           let imageLink = data.todayWorkouts?.image {
            let fullData = TodayWorkouts(title: todayTitle, description: todayDescription, workoutID: todayId)
            state.todayInfo = fullData
            return .run { send in
                do {
                    let image = try await dashboardData.getImage(imageLink)
                    await send(.updateImage(image))
                } catch {
                    return
                }
                
            }
        }
        return .none
    }
}
