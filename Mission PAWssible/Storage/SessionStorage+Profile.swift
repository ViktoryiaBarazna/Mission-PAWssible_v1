//  SessionStorage+Profile.swift
//  Mission PAWssible
//  Сохранение и чтение данных профиля текущего пользователя.

import Foundation
import UIKit

extension SessionStorage {

    // MARK: - Read

    /// Имя пользователя, указанное при регистрации.
    static func profileDisplayName(forEmail email: String) -> String? {
        defaults.string(forKey: userKey(SessionStorageKeys.Prefix.profileDisplayName, email: email))
    }

    /// Имя текущего пользователя.
    static func profileName() -> String? {
        guard let email = currentUserEmail else { return nil }
        return profileDisplayName(forEmail: email)
    }

    /// Имя для приветствия на главной.
    static func greetingName() -> String {
        profileName()?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }

    /// Телефон в профиле.
    static func profilePhone() -> String {
        guard let email = currentUserEmail else { return "" }
        return defaults.string(forKey: userKey(SessionStorageKeys.Prefix.profilePhone, email: email)) ?? ""
    }

    /// Адрес в профиле.
    static func profileAddress() -> String {
        guard let email = currentUserEmail else { return "" }
        return defaults.string(forKey: userKey(SessionStorageKeys.Prefix.profileAddress, email: email)) ?? ""
    }

    /// JPEG-данные аватара профиля.
    static func profileAvatarData() -> Data? {
        guard let email = currentUserEmail else { return nil }
        return defaults.data(forKey: userKey(SessionStorageKeys.Prefix.profileAvatar, email: email))
    }

    // MARK: - Write

    static func setProfilePhone(_ phone: String) {
        guard let email = currentUserEmail else { return }
        defaults.set(phone, forKey: userKey(SessionStorageKeys.Prefix.profilePhone, email: email))
    }

    static func setProfileAddress(_ address: String) {
        guard let email = currentUserEmail else { return }
        defaults.set(address, forKey: userKey(SessionStorageKeys.Prefix.profileAddress, email: email))
    }

    static func setProfileAvatar(_ image: UIImage) {
        guard let email = currentUserEmail,
              let data = jpegData(from: image) else { return }
        defaults.set(data, forKey: userKey(SessionStorageKeys.Prefix.profileAvatar, email: email))
    }
}
