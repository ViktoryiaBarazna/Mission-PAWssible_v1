//  ProfileOwnerData.swift
//  Mission PAWssible
//  Данные владельца для отображения в профиле.

import Foundation

struct ProfileOwnerData: Equatable {

    // MARK: - Properties
    var displayName: String
    var email: String
    var phone: String
    var address: String
    var avatarImageData: Data?
}
