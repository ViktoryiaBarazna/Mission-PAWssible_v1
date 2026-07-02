//  PlaceAnnotationCategory.swift
//  Mission PAWssible
//  Категория / рейтинг точки на карте.

import Foundation

enum PlaceAnnotationCategory: String, CaseIterable {
    case high = "⭐️"
    case medium = "👌"
    case low = "🙈"

    init?(categoryKey: String) {
        switch categoryKey {
        case "high": self = .high
        case "medium": self = .medium
        case "low": self = .low
        default: return nil
        }
    }

    var categoryKey: String {
        switch self {
        case .high: return "high"
        case .medium: return "medium"
        case .low: return "low"
        }
    }
}
