//  SessionStorage.swift
//  Mission PAWssible
//  Центральное хранилище данных пользователя в UserDefaults.

import Foundation
import UIKit

enum SessionStorage {

    // MARK: - Shared access

    /// Единая точка доступа к UserDefaults.
    static let defaults = UserDefaults.standard

    /// Email текущего пользователя или nil, если не вошёл.
    static var currentUserEmail: String? { savedEmail }

    /// Собирает ключ для данных конкретного email.
    static func userKey(_ prefix: String, email: String) -> String {
        SessionStorageKeys.userKey(prefix, email: email)
    }

    // MARK: - Session state

    /// Email последнего вошедшего пользователя.
    static var savedEmail: String? {
        defaults.string(forKey: SessionStorageKeys.savedEmail)
    }

    /// true — пользователь вошёл в аккаунт.
    static var isLoggedIn: Bool {
        defaults.bool(forKey: SessionStorageKeys.isLoggedIn)
    }

    /// true — онбординг уже пройден.
    static var isOnboardingCompleted: Bool {
        defaults.bool(forKey: SessionStorageKeys.onboardingCompleted)
    }

    // MARK: - Session actions

    /// Сохраняет сессию после входа.
    static func persistSession(email: String) {
        defaults.set(email, forKey: SessionStorageKeys.savedEmail)
        defaults.set(true, forKey: SessionStorageKeys.isLoggedIn)
        setupNotificationDefaultsIfFirstSession()
    }

    /// Завершает регистрацию: имя, сессия, онбординг.
    static func completeRegistration(name: String, email: String) {
        defaults.set(name, forKey: userKey(SessionStorageKeys.Prefix.profileDisplayName, email: email))
        NotificationService.disableAllForNewUser()
        persistSession(email: email)
        defaults.set(true, forKey: SessionStorageKeys.onboardingCompleted)
    }

    /// Сбрасывает только флаги сессии при выходе. Данные пользователя в UserDefaults остаются.
    static func clearOnLogout() {
        defaults.set(false, forKey: SessionStorageKeys.isLoggedIn)
        defaults.removeObject(forKey: SessionStorageKeys.savedEmail)
    }

    // MARK: - Shared helpers

    static func loadJSON<T: Decodable>(_ type: T.Type, key: String) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }

    static func saveJSON<T: Encodable>(_ value: T, key: String) {
        guard let data = try? JSONEncoder().encode(value) else { return }
        defaults.set(data, forKey: key)
    }

    static func jpegData(from image: UIImage) -> Data? {
        image.jpegData(compressionQuality: 0.85)
    }

    // MARK: - Private

    /// При первом входе выставляет дефолты уведомлений профиля.
    private static func setupNotificationDefaultsIfFirstSession() {
        guard defaults.object(forKey: ProfileNotification.medications.storageKey) == nil else { return }
        NotificationService.disableAllForNewUser()
    }
}
