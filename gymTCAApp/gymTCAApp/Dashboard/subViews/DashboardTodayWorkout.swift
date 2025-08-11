//
//  DashboardTodayWorkout.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 6/08/25.
//

import SwiftUI

struct DashboardTodayWorkout: View {
    var todayWorkout: TodayWorkouts?
    var image: UIImage?
    var body: some View {
        VStack(alignment: .leading) {
            Text("Today's Workout")
                .font(.title)
                .foregroundStyle(.white)
            
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 150)
                    .cornerRadius(12)
                    .clipped()
            } else {
                Rectangle()
                    .cornerRadius(12)
                    .foregroundColor(.gray)
                    .frame(height: 200)
            }
            if let title = todayWorkout?.title, let description = todayWorkout?.description {
                Text(title)
                    .font(.title)
                    .foregroundStyle(.white)
                    .fontWeight(.bold)
                Text(description)
                    .font(.callout)
                    .foregroundStyle(.text)
            }
        }
        
    }
}

#Preview {
    DashboardTodayWorkout(todayWorkout: TodayWorkouts(title: "Full Body Strength",
                                                      description: "Full Body Strength full description",
                                                      image: "nil"), image: nil)
        .background(.mainItmeBackground)
}
