//  ButtonStyling.swift
//  Mission PAWssible
//  Общие стили кнопок приложения.

import UIKit

enum ButtonStyling {

    static func stylePrimary(_ button: UIButton, cornerRadius: CGFloat = 14) {
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        button.backgroundColor = ViewPalette.accentGreen
        button.layer.cornerRadius = cornerRadius
    }

    static func styleSecondary(_ button: UIButton, fontSize: CGFloat = 15, cornerRadius: CGFloat = 14) {
        button.setTitleColor(ViewPalette.secondaryButtonTitle, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: fontSize, weight: .regular)
        button.backgroundColor = ViewPalette.secondaryButtonBackground
        button.layer.cornerRadius = cornerRadius
    }

    static func styleText(_ button: UIButton, fontSize: CGFloat = 15) {
        button.setTitleColor(ViewPalette.accentGreen, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: fontSize, weight: .regular)
        button.backgroundColor = .clear
    }

    static func styleOutlined(_ button: UIButton, cornerRadius: CGFloat = 14) {
        button.setTitleColor(ViewPalette.accentGreen, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        button.backgroundColor = .clear
        button.layer.cornerRadius = cornerRadius
        button.layer.borderWidth = 1.5
        button.layer.setDynamicBorderColor(ViewPalette.accentGreen, width: 1.5)
        button.layer.masksToBounds = true
    }

    static func styleAccentLink(_ button: UIButton) {
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .medium)
        button.setTitleColor(ViewPalette.accentGreen, for: .normal)
    }
}
