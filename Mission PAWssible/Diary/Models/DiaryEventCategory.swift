//  DiaryEventCategory.swift
//  Mission PAWssible
//  Категории событий журнала и их иконки.

import UIKit

enum DiaryEventCategory: String, Codable, CaseIterable {
    case vaccination
    case parasiteTreatment
    case medication
    case other

    var titleKey: String {
        switch self {
        case .vaccination: return "diary_category_vaccination"
        case .parasiteTreatment: return "diary_category_parasite"
        case .medication: return "diary_category_medication"
        case .other: return "diary_category_other"
        }
    }

    var iconSystemName: String {
        switch self {
        case .vaccination: return "syringe"
        case .parasiteTreatment: return "ant.fill"
        case .medication: return "pills.fill"
        case .other: return "ellipsis.circle.fill"
        }
    }

    var iconTintColor: UIColor {
        switch self {
        case .vaccination: return .systemBlue
        case .parasiteTreatment: return .systemPurple
        case .medication: return .systemOrange
        case .other: return .systemGray
        }
    }

    var iconBackgroundColor: UIColor {
        iconTintColor.withAlphaComponent(0.15)
    }
}
