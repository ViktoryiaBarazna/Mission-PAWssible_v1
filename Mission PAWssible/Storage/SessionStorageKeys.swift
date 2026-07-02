//  SessionStorageKeys.swift
//  Mission PAWssible
//  Ключи UserDefaults для профиля, питомцев, галереи, журнала.

import Foundation

enum SessionStorageKeys {

    // MARK: - Global session

    /// Email вошедшего пользователя.
    static let savedEmail = "savedEmail"

    /// Флаг «пользователь авторизован».
    static let isLoggedIn = "isLoggedIn"

    /// Флаг «онбординг уже показывали».
    static let onboardingCompleted = "onboardingCompleted"

    // MARK: - User-scoped prefixes

    /// Префиксы ключей, к которым добавляется email: `"profilePhone.user@mail.com"`.
    enum Prefix {
        static let profileDisplayName = "profileDisplayName"
        static let profilePhone = "profilePhone"
        static let profileAddress = "profileAddress"
        static let profileAvatar = "profileAvatar"
        static let savedPets = "savedPets"
        static let galleryPhotos = "galleryPhotos"
        static let galleryFavorites = "galleryFavorites"
        static let diaryEvents = "diaryEvents"
        static let notificationHistory = "notificationHistory"
    }

    // MARK: - Key builder

    /// Собирает ключ UserDefaults для конкретного пользователя.
    static func userKey(_ prefix: String, email: String) -> String {
        "\(prefix).\(email.lowercased())"
    }
}
