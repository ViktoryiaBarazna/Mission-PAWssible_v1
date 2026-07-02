//  DiaryStyling.swift
//  Mission PAWssible
//  Стили экрана журнала: таблица, карточки и форма события.

import UIKit

enum DiaryStyling {

    static func configureEventsTable(
        _ tableView: UITableView,
        dataSource: UITableViewDataSource & UITableViewDelegate
    ) {
        tableView.configureAsPlainList()
        tableView.configureWithViewController(dataSource)
        tableView.registerCells(EventCell.self)
    }

    static func styleSortButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 13, weight: .medium)
        button.setTitleColor(ViewPalette.accentGreen, for: .normal)
    }

    // MARK: - Event card

    static func styleEventCardContainer(_ view: UIView) {
        view.backgroundColor = ViewPalette.savedPetCardBackground
        view.layer.cornerRadius = 16
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.06
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        view.layer.shadowRadius = 8
    }

    static func styleEventCardIconContainer(_ view: UIView) {
        view.layer.cornerRadius = 22
        view.clipsToBounds = true
    }

    static func styleEventCardStatusBadge(_ view: UIView) {
        view.layer.cornerRadius = 12
        view.clipsToBounds = true
    }

    static func styleEventCardChevron(_ imageView: UIImageView) {
        let chevronConfig = UIImage.SymbolConfiguration(pointSize: 12, weight: .semibold)
        imageView.image = UIImage(systemName: "chevron.right", withConfiguration: chevronConfig)
        imageView.tintColor = ViewPalette.secondaryText
        imageView.contentMode = .scaleAspectFit
    }

    static func styleEventCardStatusLabel(_ label: UILabel) {
        label.font = .systemFont(ofSize: 11, weight: .medium)
    }

    static func styleEventCardStatusStack(_ stack: UIStackView) {
        stack.axis = .horizontal
        stack.spacing = 4
        stack.alignment = .center
        stack.isLayoutMarginsRelativeArrangement = true
        stack.layoutMargins = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 10)
    }

    static func styleEventCardStatusIcon(_ imageView: UIImageView) {
        imageView.contentMode = .scaleAspectFit
    }

    // MARK: - Filter chips

    static func styleFilterChipButton(_ button: UIButton, title: String) {
        var config = UIButton.Configuration.plain()
        config.title = title
        config.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 14, bottom: 8, trailing: 14)
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = .systemFont(ofSize: 13, weight: .medium)
            return outgoing
        }
        config.background.cornerRadius = 18
        button.configuration = config
        button.layer.cornerRadius = 18
        button.clipsToBounds = true
    }

    static func applyFilterChipStyle(
        to button: UIButton,
        isSelected: Bool,
        traitCollection: UITraitCollection
    ) {
        var config = button.configuration ?? .plain()
        config.baseForegroundColor = isSelected ? .white : ViewPalette.secondaryText
        config.background.backgroundColor = isSelected ? ViewPalette.accentGreen : ViewPalette.groupedCardBackground
        config.background.cornerRadius = 18
        button.configuration = config
        button.layer.borderWidth = isSelected ? 0 : 1
        button.layer.setDynamicBorderColor(
            ViewPalette.fieldBorder,
            width: isSelected ? 0 : 1,
            traitCollection: traitCollection
        )
    }

    static func styleCategoryChipButton(_ button: UIButton, title: String) {
        var config = UIButton.Configuration.plain()
        config.title = title
        config.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 8, bottom: 10, trailing: 8)
        config.titleLineBreakMode = .byWordWrapping
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = .systemFont(ofSize: 12, weight: .medium)
            return outgoing
        }
        config.background.cornerRadius = 12
        button.configuration = config
        button.layer.cornerRadius = 12
        button.clipsToBounds = true
    }

    static func makeSelectionChipButton(
        title: String,
        fontSize: CGFloat,
        cornerRadius: CGFloat
    ) -> UIButton.Configuration {
        var config = UIButton.Configuration.plain()
        config.title = title
        config.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 14, bottom: 10, trailing: 14)
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = .systemFont(ofSize: fontSize, weight: .medium)
            return outgoing
        }
        config.background.cornerRadius = cornerRadius
        return config
    }

    static func applySelectionChipStyle(to button: UIButton, isSelected: Bool) {
        var config = button.configuration ?? .plain()
        config.baseForegroundColor = isSelected ? .white : ViewPalette.secondaryText
        config.background.backgroundColor = isSelected ? ViewPalette.accentGreen : ViewPalette.secondaryButtonBackground
        button.configuration = config
    }

    // MARK: - Event overlay

    static func styleOverlayDimming(_ view: UIView) {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.35)
    }

    static func styleOverlaySheet(_ view: UIView) {
        view.backgroundColor = ViewPalette.groupedCardBackground
        view.layer.cornerRadius = 20
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
    }

    static func styleOverlayCloseButton(_ button: UIButton) {
        let closeConfig = UIImage.SymbolConfiguration(pointSize: 16, weight: .medium)
        button.setImage(UIImage(systemName: "xmark", withConfiguration: closeConfig), for: .normal)
        button.tintColor = ViewPalette.secondaryText
    }

    static func styleOverlayNameField(_ textField: UITextField, placeholder: String) {
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.backgroundColor = ViewPalette.fieldBackground
        textField.textColor = .label
        textField.font = .systemFont(ofSize: 15)
    }

    static func styleOverlayDetailsTextView(_ textView: UITextView) {
        textView.font = .systemFont(ofSize: 15)
        textView.textColor = .label
        textView.backgroundColor = ViewPalette.fieldBackground
        textView.layer.cornerRadius = 8
        textView.layer.borderWidth = 0.5
        textView.textContainerInset = UIEdgeInsets(top: 10, left: 8, bottom: 10, right: 8)
    }

    static func styleOverlayDetailsPlaceholder(_ label: UILabel, text: String) {
        label.text = text
        FormScreenStyling.styleBodySecondary(label, size: 15)
    }

    static func styleOverlayCancelButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.setTitleColor(ViewPalette.secondaryText, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
    }

    static func styleOverlayDatePicker(_ datePicker: UIDatePicker) {
        datePicker.datePickerMode = .dateAndTime
        datePicker.preferredDatePickerStyle = .compact
        datePicker.locale = Locale.current
        datePicker.tintColor = ViewPalette.accentGreen
    }
}
