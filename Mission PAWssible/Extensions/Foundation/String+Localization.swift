//  String+Localization.swift
//  Mission PAWssible
//  Расширение String: .localized для строк из Localizable.strings

import Foundation

// MARK: - Localization
extension String {

    var localized: String {
        NSLocalizedString(self, comment: "")
    }

    func localized(_ args: CVarArg...) -> String {
        String(format: NSLocalizedString(self, comment: ""), locale: nil, arguments: args)
    }
}
