//  PetCardData.swift
//  Mission PAWssible
//  Модель данных одного питомца.

import Foundation

struct PetCardData: Equatable, Codable {

    // MARK: - Properties
    var avatarImageData: Data?
    var name: String
    var animalType: String
    var breed: String
    var gender: String
    var colour: String
    var age: String
    var weight: String
    var chipNumber: Int
    var comment: String

    static let empty = PetCardData(
        avatarImageData: nil,
        name: "",
        animalType: "",
        breed: "",
        gender: "",
        colour: "",
        age: "",
        weight: "",
        chipNumber: 0,
        comment: ""
    )
}
