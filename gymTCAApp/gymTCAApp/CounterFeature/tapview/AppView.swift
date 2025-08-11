//
//  AppView.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 1/08/25.
//

import ComposableArchitecture
import SwiftUI


struct AppView: View {
    let store: StoreOf<AppFeature>
    
    var body: some View {
        TabView {
            VStack() {
                Text("Emma")
                Text("\(store.tab2.count)")
                CounterView(store: store.scope(state: \.tab1, action: \.tab1))
                
            }
            .tabItem {
                Text("Counter 1")
            }
            
            
            CounterView(store: store.scope(state: \.tab2, action: \.tab2))
                .tabItem {
                    Text("Counter 2")
                }
        }
    }
}

#Preview {
    AppView(
        store: Store(initialState: AppFeature.State()) {
            AppFeature()
        }
    )
}
