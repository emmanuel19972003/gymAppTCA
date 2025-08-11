//
//  ErrorViewEntity.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 31/07/25.
//

import SwiftUI

enum ErrorType {
    case error
    case warning
    case success
    
    var icon: String {
        switch self {
            
        case .error:
            return "exclamationmark.octagon.fill"
        case .warning:
            return "exclamationmark.circle.fill"
        case .success:
            return "checkmark.circle.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .error:
            return .red
        case .warning:
            return .yellow
        case .success:
            return  .green
        }
    }
}
