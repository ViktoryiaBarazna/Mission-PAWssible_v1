//  PetGender.swift
//  Mission PAWssible
//  Пол питомца.

import Foundation

enum PetGender: String, CaseIterable {
    case male
    case female

    // MARK: - Properties
    var titleKey: String {
        switch self {
        case .male: return "pet_profile_gender_male"
        case .female: return "pet_profile_gender_female"
        }
    }

    var localizedTitle: String { titleKey.localized }

    static func from(stored value: String) -> PetGender? {
        if let gender = PetGender(rawValue: value) {
            return gender
        }
        return allCases.first { $0.localizedTitle == value }
    }
}
