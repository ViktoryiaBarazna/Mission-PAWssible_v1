//  UserCredentialsStore.swift
//  Mission PAWssible
//  Хранение email и пароля в Keychain.

import Foundation
import Security

protocol UserCredentialsStoreProtocol: AnyObject {
    func isEmailRegistered(_ email: String) -> Bool
    func loadPassword(email: String) -> String?
    func savePassword(email: String, password: String) -> Bool
    func saveGoogleAccount(email: String) -> Bool
}

final class UserCredentialsStore: UserCredentialsStoreProtocol {

    // MARK: - Properties
    private let service = "com.missionPAWssible.app"
    private static let googleAccountMarker = "__google_sign_in__"

    // MARK: - Public
    func isEmailRegistered(_ email: String) -> Bool {
        let query = baseQuery(for: email)
        return SecItemCopyMatching(query as CFDictionary, nil) == errSecSuccess
    }

    func loadPassword(email: String) -> String? {
        let account = email.trimmingCharacters(in: .whitespacesAndNewlines)
        var query = baseQuery(for: account)
        query[kSecReturnData as String] = true

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess,
              let data = result as? Data,
              let password = String(data: data, encoding: .utf8) else {
            return nil
        }

        return password
    }

    func savePassword(email: String, password: String) -> Bool {
        guard let passwordData = password.data(using: .utf8) else { return false }
        if isEmailRegistered(email) { return false }

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: email,
            kSecValueData as String: passwordData,
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlocked,
        ]

        return SecItemAdd(query as CFDictionary, nil) == errSecSuccess
    }

    func saveGoogleAccount(email: String) -> Bool {
        savePassword(email: email, password: Self.googleAccountMarker)
    }

    // MARK: - Private
    private func baseQuery(for email: String) -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: email,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]
    }
}
