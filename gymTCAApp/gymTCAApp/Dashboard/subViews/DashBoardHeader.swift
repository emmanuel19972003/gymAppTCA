//
//  DashBoardHeader.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 29/07/25.
//

import SwiftUI

struct DashBoardHeader: View {
    let workoutCompleted: String
    let workoutRemaining: String
    let totalWorkouts: String
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                SquareItem(title: "Workouts Completed", textBody: workoutCompleted)
                SquareItem(title: "Workouts Remaining", textBody: workoutRemaining)
            }
            SquareItem(title: "Weekly Goal", textBody: totalWorkouts)
        }
    }
}

#Preview {
    DashBoardHeader(workoutCompleted: "2", workoutRemaining: "2", totalWorkouts: "2")
}
