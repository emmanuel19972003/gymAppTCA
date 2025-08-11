//
//  ErrorViewReducer.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 31/07/25.
//

import ComposableArchitecture

@Reducer
struct ErrorViewReducer {
    
    struct State: Equatable {}
    
    enum Action {
        case dismiss
        case retry
    }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
                
            case .dismiss:
                print("dismiss")
                return .none
            case .retry:
                print("dismiss")
                return .none
            }
        }
    }
    
}
