//  PetCardRow.swift
//  Mission PAWssible
//  Строки таблицы карточки питомца.

import Foundation

enum PetCardRow {
    case photo
    case name
    case animalType
    case breed
    case gender
    case colour
    case age
    case weight
    case chipNumber
    case comment

    // MARK: - Properties
    static let ordered: [PetCardRow] = [
        .photo,
        .name,
        .animalType,
        .breed,
        .gender,
        .colour,
        .age,
        .weight,
        .chipNumber,
        .comment
    ]

    var infoField: PetCardInfoField? {
        switch self {
        case .name: return .name
        case .breed: return .breed
        case .colour: return .colour
        case .age: return .age
        case .weight: return .weight
        case .chipNumber: return .chipNumber
        case .comment: return .comment
        case .animalType, .photo, .gender: return nil
        }
    }
}
