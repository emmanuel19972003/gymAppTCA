//
//  gymTCAAppApp.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 28/07/25.
//

import ComposableArchitecture
import SwiftUI

@main
struct gymTCAAppApp: App {
    static let store = Store(initialState: MainDashboardReducer.State()) {
        MainDashboardReducer()
//        ._printChanges()
    }
    
    var body: some Scene {
      WindowGroup {
          MainDashboardView(store: gymTCAAppApp.store)
      }
    }
  }
