//
//  MainDashboardEntity.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 5/08/25.
//

import Foundation

struct dashboardData {
    let workoutCompleted: String?
    let workoutRemaining: String?
    let totalWorkouts: String?
}

struct DashboardDataResponse: Codable {
    let dashboardData: DashboardData?
}

// MARK: - DashboardData
struct DashboardData: Codable {
    let completedWorkouts, remainingWorkouts, totalWorkouts: String?
    var todayWorkouts: TodayWorkouts?
    var workoutLog: [WorkoutLogResponse]?
}

// MARK: - TodayWorkouts
struct TodayWorkouts: Codable, Equatable {
    var title, description: String?
    var image: String?
    var workoutID: String?
}
