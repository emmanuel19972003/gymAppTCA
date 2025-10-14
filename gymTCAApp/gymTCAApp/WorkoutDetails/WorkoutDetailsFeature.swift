//
//  WorkoutDetailsFeature.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 15/08/25.
//

import ComposableArchitecture
import SwiftUI

@Reducer
struct WorkoutDetailsFeature {
    @ObservableState
    struct State: Equatable {
        let image: UIImage
        let todayWorkout: TodayWorkouts?
        var exercise: [WorkoutLogEntity]?
    }
    
    
    enum Action {
        case startButtonTapped
        case didApear(String)
        case updateExercise(WorkoutInfo)
        case printSomething
    }
    
    @Dependency(\.WorkoutDetailsData) var workoutDetailsData
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .startButtonTapped:
                return .none
            case let .updateExercise(exercise):
                state.exercise = setExercise(workoutLogs: exercise.exercises)
                return .none
                
            case let .didApear(workoutId):
                return .run { [workoutId = workoutId] state in
                    do {
                        let data = try await workoutDetailsData.fetch(workoutId)
                        await state(.updateExercise(data))
                    }
                    catch {
                        print("error")
                    }
                    
                }
            case .printSomething:
                print("estoy adentro ")
                return .none
            }
        }
    }
    
    func setExercise(workoutLogs: [WorkoutLogResponse]?) -> [WorkoutLogEntity] {
        guard let logs = workoutLogs else {return []}
        let fixWorkout = logs.map {
            $0.workoutIdentifiable()
        }
        return fixWorkout
    }
}
