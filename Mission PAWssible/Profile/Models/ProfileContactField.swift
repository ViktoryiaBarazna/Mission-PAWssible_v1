//  ProfileContactField.swift
//  Mission PAWssible
//  Тип поля контакта в профиле (телефон, адрес, email).

enum ProfileContactField {
    case phone
    case address
    case email

    // MARK: - Properties
    var iconName: String {
        switch self {
        case .phone: return "phone.fill"
        case .address: return "location.fill"
        case .email: return "envelope.fill"
        }
    }

    var titleKey: String {
        switch self {
        case .phone: return "profile_row_phone"
        case .address: return "profile_row_address"
        case .email: return "profile_row_email"
        }
    }

    var isEditable: Bool {
        switch self {
        case .phone, .address: return true
        case .email: return false
        }
    }
}
