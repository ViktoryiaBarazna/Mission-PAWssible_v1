//  PetCardInfoField.swift
//  Mission PAWssible
//  Поля информации о питомце (имя, порода, возраст…)

enum PetCardInfoField {
    case name
    case animalType
    case breed
    case gender
    case colour
    case age
    case weight
    case chipNumber
    case comment

    var titleKey: String {
        switch self {
        case .name: return "pet_profile_row_name"
        case .animalType: return "pet_profile_row_animalType"
        case .breed: return "pet_profile_row_breed"
        case .gender: return "pet_profile_row_gender"
        case .colour: return "pet_profile_row_colour"
        case .age: return "pet_profile_row_age"
        case .weight: return "pet_profile_row_weight"
        case .chipNumber: return "pet_profile_row_chipNumber"
        case .comment: return "pet_profile_row_comment"
        }
    }

    var editTitleKey: String {
        switch self {
        case .name: return "pet_profile_edit_name_title"
        case .animalType: return "pet_profile_edit_animalType_title"
        case .breed: return "pet_profile_edit_breed_title"
        case .gender: return "pet_profile_edit_gender_title"
        case .colour: return "pet_profile_edit_colour_title"
        case .age: return "pet_profile_edit_age_title"
        case .weight: return "pet_profile_edit_weight_title"
        case .chipNumber: return "pet_profile_edit_chipNumber_title"
        case .comment: return "pet_profile_edit_comment_title"
        }
    }

    var usesTextInputAlert: Bool {
        switch self {
        case .animalType, .gender: return false
        default: return true
        }
    }

    func value(from data: PetCardData) -> String {
        switch self {
        case .name: return data.name
        case .animalType:
            return PetAnimalType.from(stored: data.animalType)?.localizedTitle ?? data.animalType
        case .breed: return data.breed
        case .gender:
            return PetGender.from(stored: data.gender)?.localizedTitle ?? data.gender
        case .colour: return data.colour
        case .age: return data.age
        case .weight: return data.weight
        case .chipNumber:
            return data.chipNumber == 0 ? "" : String(data.chipNumber)
        case .comment: return data.comment
        }
    }
}
