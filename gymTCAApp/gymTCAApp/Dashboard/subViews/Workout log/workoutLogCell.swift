//
//  workoutLogCell.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 12/08/25.
//

import SwiftUI

struct workoutLogCell: View {
    let workoutLogData: WorkoutLogEntity
    let isCompact: Bool
    
    init(workoutLogData: WorkoutLogEntity) {
        self.workoutLogData = workoutLogData
        self.isCompact = false
    }
    
    init(workoutLogData: WorkoutLogEntity, isCompact: Bool) {
        self.workoutLogData = workoutLogData
        self.isCompact = isCompact
    }
    
    var body: some View {
        HStack() {
            ZStack() {
                Rectangle()
                    .cornerRadius(8)
                    .frame(width: 48, height: 48)
                    .foregroundStyle(.mainItmeBackground)
                Image(workoutLogIcons(rawValue: workoutLogData.icon).icon())
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 24, height: 24)
            }
            VStack(alignment: .leading) {
                Text("\(workoutLogData.title ?? "")")
                    .foregroundStyle(.white)
                Text("\(workoutLogData.subTitle ?? "")")
                    .foregroundStyle(.text)
            }
            Spacer()
        }
        .padding(.vertical, isCompact ? 0 : 8)
        .frame(maxWidth: .infinity)
        
    }
}

#Preview {
    workoutLogCell(workoutLogData: WorkoutLogEntity(icon: "bone", title: "Upper body", subTitle: "2024-08-12", linkData: "un URL"))
        .background(.appBackground)
}
