//  UILabel+FormValueDisplay.swift
//  Mission PAWssible

import UIKit

extension UILabel {

    func setFormValueDisplay(_ value: String, emptyPlaceholder: String) {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            text = emptyPlaceholder
            textColor = ViewPalette.secondaryText.withAlphaComponent(0.55)
        } else {
            text = trimmed
            textColor = .label
        }
    }
}
