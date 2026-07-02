//  AuthFormStyling.swift
//  Mission PAWssible
//  Уникальные стили экранов входа и регистрации (логотип и поля ввода).

import SnapKit
import UIKit

enum AuthFormStyling {

    // MARK: - Auth logo

    static func styleAuthLogo(container: UIView, imageView: UIImageView) {
        container.backgroundColor = ViewPalette.accentGreen
        container.clipsToBounds = true
        container.layer.cornerRadius = 60

        let pawConfig = UIImage.SymbolConfiguration(pointSize: 52, weight: .medium)
        imageView.image = UIImage(systemName: "pawprint", withConfiguration: pawConfig)
        imageView.tintColor = UIColor(white: 0.12, alpha: 1)
        imageView.contentMode = .scaleAspectFit
    }

    // MARK: - Text fields

    static func styleTextField(_ textField: UITextField, placeholder: String, isSecure: Bool) {
        textField.placeholder = placeholder
        textField.isSecureTextEntry = isSecure
        textField.font = .systemFont(ofSize: 16)
        textField.textColor = .label
        textField.backgroundColor = ViewPalette.fieldBackground
        textField.layer.cornerRadius = 12
        textField.layer.setDynamicBorderColor(ViewPalette.fieldBorder, width: 1)
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 14, height: 0))
        textField.leftViewMode = .always
    }

    static func addLeftIcon(to textField: UITextField, iconName: String) {
        let iconImageView = UIImageView(frame: CGRect(x: 10, y: 10, width: 20, height: 20))
        iconImageView.image = UIImage(systemName: iconName)
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.tintColor = ViewPalette.secondaryText

        let iconContainer = UIView(frame: CGRect(x: 0, y: 0, width: 40, height: 44))
        iconContainer.isUserInteractionEnabled = false
        iconContainer.addSubview(iconImageView)

        textField.leftView = iconContainer
        textField.leftViewMode = .always
    }

    static func configureOrDivider(_ stack: UIStackView) {
        let leftLine = UIView()
        let rightLine = UIView()
        let orLabel = UILabel()

        leftLine.backgroundColor = ViewPalette.fieldBorder
        rightLine.backgroundColor = ViewPalette.fieldBorder
        orLabel.text = "auth_or_divider".localized
        FormScreenStyling.styleCaption(orLabel)

        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 12
        stack.distribution = .fill
        stack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        [leftLine, orLabel, rightLine].forEach { stack.addArrangedSubview($0) }

        leftLine.snp.makeConstraints { $0.height.equalTo(1) }
        rightLine.snp.makeConstraints { $0.height.equalTo(1) }
        orLabel.setContentHuggingPriority(.required, for: .horizontal)
        leftLine.setContentHuggingPriority(.defaultLow, for: .horizontal)
        rightLine.setContentHuggingPriority(.defaultLow, for: .horizontal)
    }

    static func makeGoogleSignInButton() -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle("google_sign_in_button".localized, for: .normal)
        ButtonStyling.styleOutlined(button)
        return button
    }
}
