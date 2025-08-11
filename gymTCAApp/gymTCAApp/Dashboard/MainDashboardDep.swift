//
//  MainDashboardDep.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 5/08/25.
//

import ComposableArchitecture
import SwiftUI

struct MainDashboardClient: DependencyKey {
    
    static let isTest = false

    var fetch: () async throws -> DashboardDataResponse = {
        if isTest {
            try await Task.sleep(for: .seconds(1))
            return MainDashboardDataProvider.dashboardData
        }
        return try await NetworkManager.shared.fetchData(url: "http://localhost:80/DashboardInfo")
    }
    
    var getImage: (String) async throws -> UIImage = { url in
        let imageData: Data = try await NetworkManager.shared.fetchRawData(url: url)
        return UIImage(data: imageData) ?? UIImage()
    }
    
    static let liveValue = MainDashboardClient()
}

extension DependencyValues {
    var dashboardData: MainDashboardClient {
        get { self[MainDashboardClient.self] }
        set { self[MainDashboardClient.self] = newValue }
    }
}

struct MainDashboardDataProvider {
    static let dashboardData = DashboardDataResponse(dashboardData: DashboardData(completedWorkouts: "1",
                                                                                 remainingWorkouts: "2",
                                                                                 totalWorkouts: "3",
                                                                                 todayWorkouts: TodayWorkouts(title: "Un Entrenamiento",
                                                                                                              description: "Una description completa",
                                                                                                              image: "https://picsum.photos/300/200")))
}
