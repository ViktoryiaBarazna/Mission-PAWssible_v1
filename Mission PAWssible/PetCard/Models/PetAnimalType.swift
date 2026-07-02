//  PetAnimalType.swift
//  Mission PAWssible
//  Тип животного (собака, кошка и т.д.).

import Foundation

enum PetAnimalType: String, CaseIterable {
    case dog
    case cat
    case rabbit
    case hamster
    case guineaPig
    case parrot
    case fish
    case turtle
    case ferret
    case bird
    case other

    // MARK: - Properties
    var titleKey: String {
        switch self {
        case .dog: return "pet_animal_type_dog"
        case .cat: return "pet_animal_type_cat"
        case .rabbit: return "pet_animal_type_rabbit"
        case .hamster: return "pet_animal_type_hamster"
        case .guineaPig: return "pet_animal_type_guinea_pig"
        case .parrot: return "pet_animal_type_parrot"
        case .fish: return "pet_animal_type_fish"
        case .turtle: return "pet_animal_type_turtle"
        case .ferret: return "pet_animal_type_ferret"
        case .bird: return "pet_animal_type_bird"
        case .other: return "pet_animal_type_other"
        }
    }

    var localizedTitle: String { titleKey.localized }

    static func from(stored value: String) -> PetAnimalType? {
        if let type = PetAnimalType(rawValue: value) {
            return type
        }
        return allCases.first { $0.localizedTitle == value }
    }
}
