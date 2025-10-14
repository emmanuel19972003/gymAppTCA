//
//  workoutLogEntities.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 12/08/25.
//

import Foundation
import DeveloperToolsSupport

struct WorkoutLogResponse: Codable, Equatable {
    let icon: String?
    let title: String?
    let subTitle: String?
    let linkData: String?
    
    func workoutIdentifiable() -> WorkoutLogEntity {
        return WorkoutLogEntity(icon: icon, title: title, subTitle: subTitle, linkData: linkData)
    }
}

struct WorkoutLogEntity: Identifiable, Equatable {
    let id = UUID()
    let icon: String?
    let title: String?
    let subTitle: String?
    let linkData: String?
}

enum workoutLogIcons {
    
    init(rawValue: String?) {
        if rawValue == "dumbbell" {
            self = .dumbbell
        } else if rawValue == "bone" {
            self = .bone
        } else if rawValue == "heart" {
            self = .heart
        } else if rawValue == "wave" {
            self = .wave
        } else {
            self = .defaultIcon
        }
    }
    
    case dumbbell
    case bone
    case heart
    case wave
    case defaultIcon
    
    func icon() -> ImageResource {
        switch self {
        case .dumbbell:
            return .dumbbell
        case .bone:
            return .bone
        case .heart:
            return .heart
        case .wave:
            return .wave
        case .defaultIcon:
            return .dumbbell
        }
    }
}
