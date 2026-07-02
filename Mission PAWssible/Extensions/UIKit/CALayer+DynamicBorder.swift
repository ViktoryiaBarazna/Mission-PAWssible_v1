//  CALayer+DynamicBorder.swift
//  Mission PAWssible
//  Установка borderColor с учётом светлой/тёмной темы.

import UIKit

// MARK: - Dynamic Border
extension CALayer {

    /// Обновляет `borderColor` с учётом текущей темы (для динамических `UIColor`).
    func setDynamicBorderColor(_ color: UIColor, width: CGFloat = 1, traitCollection: UITraitCollection? = nil) {
        borderWidth = width
        if let traitCollection {
            borderColor = color.resolvedColor(with: traitCollection).cgColor
        } else {
            borderColor = color.cgColor
        }
    }
}
