//  FormScreenStyling.swift
//  Mission PAWssible
//  Единая типографика приложения (только оформление, без текста).

import UIKit

enum FormScreenStyling {

    // MARK: - Screen headers

    static func styleScreenTitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 22, weight: .bold),
            lines: 0
        )
    }

    static func styleScreenSubtitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 12),
            color: ViewPalette.secondaryText,
            lines: 0
        )
    }

    static func styleAuthHeroTitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 28, weight: .bold),
            alignment: .center,
            lines: 0
        )
    }

    // MARK: - Form fields

    static func styleFieldTitleLabel(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 12, weight: .regular),
            color: ViewPalette.secondaryText
        )
    }

    static func styleFieldValueLabel(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 15, weight: .regular),
            lines: 0
        )
    }

    static func styleAuthFieldLabel(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 14, weight: .medium),
            color: .secondaryLabel
        )
    }

    static func styleFormSectionLabel(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 13, weight: .medium),
            color: ViewPalette.secondaryText
        )
    }

    // MARK: - Body text

    static func styleSectionHeader(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 12, weight: .semibold),
            color: ViewPalette.secondaryText
        )
    }

    static func styleLargeSectionTitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 17, weight: .bold),
            alignment: .left,
            lines: 0
        )
    }

    static func styleCaption(
        _ label: UILabel,
        alignment: NSTextAlignment = .natural,
        lines: Int = 0,
        color: UIColor = ViewPalette.secondaryText
    ) {
        apply(
            to: label,
            font: .systemFont(ofSize: 12),
            color: color,
            alignment: alignment,
            lines: lines
        )
    }

    static func styleEmptyState(_ label: UILabel, fontSize: CGFloat = 14) {
        apply(
            to: label,
            font: .systemFont(ofSize: fontSize),
            color: ViewPalette.secondaryText,
            alignment: .center,
            lines: 0
        )
    }

    static func styleBodySemibold(_ label: UILabel, lines: Int = 0) {
        apply(
            to: label,
            font: .systemFont(ofSize: 15, weight: .semibold),
            lines: lines
        )
    }

    static func styleBodySecondary(_ label: UILabel, size: CGFloat = 14, lines: Int = 0) {
        apply(
            to: label,
            font: .systemFont(ofSize: size),
            color: ViewPalette.secondaryText,
            lines: lines
        )
    }

    static func styleDescription(_ label: UILabel, alignment: NSTextAlignment = .center) {
        apply(
            to: label,
            font: .systemFont(ofSize: 14),
            color: ViewPalette.secondaryText,
            alignment: alignment,
            lines: 0
        )
    }

    static func styleSecondaryCenteredBody(_ label: UILabel, size: CGFloat = 16) {
        apply(
            to: label,
            font: .systemFont(ofSize: size),
            color: ViewPalette.secondaryText,
            alignment: .center,
            lines: 0
        )
    }

    static func styleAuthPrompt(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 15, weight: .regular),
            color: ViewPalette.secondaryText,
            alignment: .center
        )
    }

    static func styleModalTitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 18, weight: .bold),
            alignment: .center
        )
    }

    // MARK: - Main screen

    static func styleAccentBrandTitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 22, weight: .bold),
            color: ViewPalette.accentGreen,
            alignment: .center,
            lines: 2
        )
    }

    static func styleHeroTitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 26, weight: .bold),
            alignment: .center,
            lines: 0
        )
    }

    static func styleCardTitle(_ label: UILabel, color: UIColor = ViewPalette.titleGreen) {
        apply(
            to: label,
            font: .systemFont(ofSize: 16, weight: .bold),
            color: color,
            alignment: .center,
            lines: 0
        )
    }

    static func styleCardActionTitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 15, weight: .bold),
            alignment: .center,
            lines: 0
        )
    }

    static func styleAddAnotherPetAccentTitle(_ label: UILabel) {
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = ViewPalette.addAnotherPetAccent
        label.textAlignment = .center
        label.numberOfLines = 2
        label.setContentCompressionResistancePriority(.required, for: .horizontal)
    }

    static func stylePetNameLabel(_ label: UILabel) {
        label.font = .systemFont(ofSize: 15, weight: .bold)
        label.textColor = .label
        label.numberOfLines = 1
        label.lineBreakMode = .byTruncatingTail
        label.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
    }

    static func stylePetAgeLabel(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 13, weight: .bold)
        )
    }

    static func styleReminderRowTitle(_ label: UILabel) {
        apply(
            to: label,
            font: .systemFont(ofSize: 15, weight: .semibold),
            lines: 2
        )
    }

    // MARK: - Private

    private static func apply(
        to label: UILabel,
        font: UIFont,
        color: UIColor = .label,
        alignment: NSTextAlignment = .natural,
        lines: Int = 0
    ) {
        label.font = font
        label.textColor = color
        label.textAlignment = alignment
        label.numberOfLines = lines
    }
}
