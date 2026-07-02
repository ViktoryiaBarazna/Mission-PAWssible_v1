//  AuthValidator.swift
//  Mission PAWssible
//  Проверка email, пароля и правил пароля при регистрации.

import Foundation

enum AuthValidator {

    // MARK: - Public
    static func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }

    static func isValidPassword(_ password: String) -> Bool {
        guard password.count >= 8 else { return false }

        let hasUppercase = password.range(of: "[A-Z]", options: .regularExpression) != nil
        let hasLowercase = password.range(of: "[a-z]", options: .regularExpression) != nil

        let digitsAndSymbols = CharacterSet.decimalDigits
            .union(.punctuationCharacters)
            .union(.symbols)

        let hasDigitOrSymbol = password.unicodeScalars.contains { digitsAndSymbols.contains($0) }

        return hasUppercase && hasLowercase && hasDigitOrSymbol
    }
}
