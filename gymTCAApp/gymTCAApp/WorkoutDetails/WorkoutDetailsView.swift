//
//  WorkoutDetailsView.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 13/08/25.
//

import ComposableArchitecture
import SwiftUI

struct WorkoutDetailsView: View {
    let store: StoreOf<WorkoutDetailsFeature>
    var body: some View {
        ScrollView() {
            VStack(alignment: .leading, spacing: 16) {
                Image(uiImage: store.image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 300)
                    .clipped()
                
                Group {
                    Text(store.todayWorkout?.title ?? "")
                        .font(.title)
                        .foregroundStyle(.white)
                    Text(store.todayWorkout?.description ?? "")
                        .foregroundStyle(.white)
                    Text("Exercises")
                        .font(.title3)
                        .foregroundStyle(.white)
                    ForEach(store.exercise ?? []) { item in
                        workoutLogCell(workoutLogData: item, isCompact: true)
                    }
                    HStack {
                        Spacer()
                        Button {
                            print("Start")
                        } label: {
                            Text("Start workout")
                                .foregroundStyle(.white)
                                .padding()
                                .background {
                                    Capsule()
                                        .foregroundStyle(.blue)
                                }
                            
                            
                        }
                        Spacer()
                    }
                    

                }
                .padding(.horizontal, 16)
                Spacer()
                
            }
        }
        .background(.appBackground)
        .toolbar {
            ToolbarItem(placement: .principal) {
                VStack {
                    Text("Workout details")
                        .font(.headline)
                        .foregroundStyle(.white)
                }
            }
        }
        .id("WorkoutDetails")
        .toolbarBackground(.hidden, for: .navigationBar)
        .onAppear {
            guard let id = store.todayWorkout?.workoutID else { return }
            store.send(.didApear(id))
        }
    }
}

#Preview {
    NavigationStack {
        WorkoutDetailsView(store: Store(initialState: WorkoutDetailsFeature.State(image: UIImage(systemName: "photo.fill") ?? UIImage(), todayWorkout: TodayWorkouts(title: "Title", description: "this is a regular description", image: nil, workoutID: nil)), reducer: {
            WorkoutDetailsFeature()
        }))
    }
}
