//
//  DashboardWorkoutLogCell.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 12/08/25.
//

import SwiftUI

struct DashboardWorkoutLogCell: View {
    var workoutLogData: [WorkoutLogEntity]?
    var tapAction: ((String?) -> ())?
    var body: some View {
        VStack(alignment: .leading) {
            Text("Workout Log")
                .foregroundStyle(.white)
                .font(.title)
            ForEach(workoutLogData ?? []) { item in
                workoutLogCell(workoutLogData: item)
                    .onTapGesture {
                        tapAction?(item.linkData)
                    }
            }
        }
    }
}

#Preview {
    DashboardWorkoutLogCell(workoutLogData:
                                [WorkoutLogEntity(icon: "bone", title: "work out 1", subTitle: "2024-07-25", linkData: "Un link"),
                                 WorkoutLogEntity(icon: "dumbbell", title: "work out 2", subTitle: "2024-07-11", linkData: "Un link"),
                                 WorkoutLogEntity(icon: "heart", title: "work out 3", subTitle: "2024-07-01", linkData: "Un link"),
                                 WorkoutLogEntity(icon: "wave", title: "work out 4", subTitle: "2024-07-08", linkData: "Un link"),
                                 WorkoutLogEntity(icon: "error", title: "work out 5", subTitle: "2024-07-31", linkData: "Un link")])
    .background(.appBackground)
}
