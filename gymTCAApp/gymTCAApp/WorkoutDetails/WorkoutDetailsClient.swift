//
//  WorkoutDetailsClient.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 19/08/25.
//

import ComposableArchitecture



// MARK: - WorkoutInfo
struct WorkoutInfo: Codable {
    let id, titulo, descripcion: String
    let imagen: String
    let exercises: [WorkoutLogResponse]
}

struct WorkoutDetailsClient: DependencyKey {
    static let liveValue = WorkoutDetailsClient()
    
    static let isTest = false
    
    var fetch: (String) async throws -> WorkoutInfo = { workoutId in
        if isTest {
            try await Task.sleep(for: .seconds(0.5))
            return WorkoutDetailsDataProvider.mokData
        }
        return try await NetworkManager.shared.fetchData(url: "http://localhost:80/workouts/id/\(workoutId)")
    }
}

extension DependencyValues {
    var WorkoutDetailsData: WorkoutDetailsClient {
        get { self[WorkoutDetailsClient.self] }
        set { self[WorkoutDetailsClient.self] = newValue }
    }
}

struct WorkoutDetailsDataProvider {
    static let mokData = (WorkoutInfo(id: "fullBody",
                                      titulo: "Full Body Workout",
                                      descripcion: "A complete workout for the whole body",
                                      imagen: "https://picsum.photos/300/200",
                                      exercises: [WorkoutLogResponse(icon: "dumbbell",
                                                                     title: "bicep curls",
                                                                     subTitle: "3 sets - 12 reps",
                                                                     linkData: "")]))
}
