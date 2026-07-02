//  PetCardMode.swift
//  Mission PAWssible
//  Режим экрана: создать нового питомца или редактировать существующего.

import Foundation

enum PetCardMode: Equatable {
    case createNew
    case editExisting(petIndex: Int)
}
