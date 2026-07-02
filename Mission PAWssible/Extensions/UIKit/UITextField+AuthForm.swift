//  UITextField+AuthForm.swift
//  Mission PAWssible
//  Настройка текстовых полей auth-экранов (email, пароль).

import UIKit

extension UITextField {

    func configureAsNameField(
        placeholder: String,
        delegate: UITextFieldDelegate?
    ) {
        AuthFormStyling.styleTextField(
            self,
            placeholder: placeholder,
            isSecure: false
        )
        autocapitalizationType = .words
        returnKeyType = .next
        self.delegate = delegate
        AuthFormStyling.addLeftIcon(
            to: self,
            iconName: "person"
        )
        updateAuthBorderWhenThemeChanges()
    }

    func configureAsEmailField(
        placeholder: String,
        returnKey: UIReturnKeyType = .next,
        delegate: UITextFieldDelegate?
    ) {
        AuthFormStyling.styleTextField(
            self,
            placeholder: placeholder,
            isSecure: false
        )
        keyboardType = .emailAddress
        autocapitalizationType = .none
        self.returnKeyType = returnKey
        self.delegate = delegate
        AuthFormStyling.addLeftIcon(
            to: self,
            iconName: "envelope"
        )
        updateAuthBorderWhenThemeChanges()
    }

    func configureAsPasswordField(
        placeholder: String,
        returnKey: UIReturnKeyType,
        delegate: UITextFieldDelegate?
    ) {
        AuthFormStyling.styleTextField(
            self,
            placeholder: placeholder,
            isSecure: true
        )
        self.returnKeyType = returnKey
        self.delegate = delegate
        AuthFormStyling.addLeftIcon(
            to: self,
            iconName: "lock"
        )
        updateAuthBorderWhenThemeChanges()
    }

    /// При смене Light/Dark перекрашиваеем рамку поля.
    private func updateAuthBorderWhenThemeChanges() {
        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (self: UITextField, _) in
            self.layer.setDynamicBorderColor(
                ViewPalette.fieldBorder,
                width: 1,
                traitCollection: self.traitCollection
            )
        }
    }
}
