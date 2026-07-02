//  RegisterViewController.swift
//  Mission PAWssible
//  Экран регистрации нового пользователя.

import UIKit
import SnapKit

final class RegisterViewController: AuthFormViewController {

    // MARK: - ViewModel
    private let viewModel: RegisterViewModelLogic

    // MARK: - Subviews
    private let nameLabel = UILabel()
    private let nameTextField = UITextField()
    private let emailLabel = UILabel()
    private let emailTextField = UITextField()
    private let passwordLabel = UILabel()
    private let passwordTextField = UITextField()
    private let repeatPasswordLabel = UILabel()
    private let repeatPasswordTextField = UITextField()
    private let passwordRulesContainerView = UIView()
    private let passwordRulesTitleLabel = UILabel()
    private let passwordRulesLabel = UILabel()
    private let registerButton = UIButton(type: .system)
    private let loginRowStack = UIStackView()
    private let hasAccountLabel = UILabel()
    private let loginButton = UIButton(type: .system)
    private let privacyPolicyLabel = UILabel()

    // MARK: - Init
    init(viewModel: RegisterViewModelLogic) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        setNavigationTitle("register_head".localized)
        setHero(title: "register_title".localized, subtitle: "register_subtitle".localized)
        super.viewDidLoad()
    }

    // MARK: - AuthFormViewController
    override func setupFormSubviews() {
        nameLabel.text = "register_name_label".localized
        FormScreenStyling.styleAuthFieldLabel(nameLabel)
        nameTextField.configureAsNameField(
            placeholder: "register_name_placeholder".localized,
            delegate: self
        )

        emailLabel.text = "login_register_email".localized
        FormScreenStyling.styleAuthFieldLabel(emailLabel)
        emailTextField.configureAsEmailField(
            placeholder: "email_placeholder".localized,
            delegate: self
        )

        passwordLabel.text = "login_register_password".localized
        FormScreenStyling.styleAuthFieldLabel(passwordLabel)
        passwordTextField.configureAsPasswordField(
            placeholder: "register_password_placeholder".localized,
            returnKey: .next,
            delegate: self
        )

        repeatPasswordLabel.text = "register_password_confirmation".localized
        FormScreenStyling.styleAuthFieldLabel(repeatPasswordLabel)
        repeatPasswordTextField.configureAsPasswordField(
            placeholder: "register_password_confirmation_placeholder".localized,
            returnKey: .done,
            delegate: self
        )

        passwordRulesContainerView.backgroundColor = ViewPalette.rulesBackground
        passwordRulesContainerView.layer.cornerRadius = 16

        passwordRulesTitleLabel.text = "register_password_rules_title".localized
        passwordRulesTitleLabel.font = .systemFont(ofSize: 12, weight: .bold)
        passwordRulesTitleLabel.textColor = ViewPalette.accentGreen
        passwordRulesTitleLabel.numberOfLines = 0

        passwordRulesLabel.text = "register_password_rules".localized
        FormScreenStyling.styleCaption(passwordRulesLabel)
        passwordRulesLabel.textAlignment = .left
        passwordRulesTitleLabel.textAlignment = .left

        registerButton.setTitle("register_button".localized, for: .normal)
        ButtonStyling.stylePrimary(registerButton)
        registerButton.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)

        hasAccountLabel.text = "register_has_account".localized
        FormScreenStyling.styleAuthPrompt(hasAccountLabel)

        loginButton.setTitle("login_button".localized, for: .normal)
        ButtonStyling.styleText(loginButton)
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)

        loginRowStack.axis = .horizontal
        loginRowStack.alignment = .center
        loginRowStack.spacing = 4

        privacyPolicyLabel.text = "register_terms_confirmation".localized
        FormScreenStyling.styleCaption(privacyPolicyLabel)

        [
            nameLabel,
            nameTextField,
            emailLabel,
            emailTextField,
            passwordLabel,
            passwordTextField,
            repeatPasswordLabel,
            repeatPasswordTextField,
            passwordRulesContainerView,
            registerButton,
            loginRowStack,
            privacyPolicyLabel
        ]
        .forEach { contentView.addSubview($0) }

        [passwordRulesTitleLabel, passwordRulesLabel].forEach { passwordRulesContainerView.addSubview($0) }
        [hasAccountLabel, loginButton].forEach { loginRowStack.addArrangedSubview($0) }
    }

    override func setupFormConstraints() {
        nameLabel.snp.makeConstraints {
            $0.top.equalTo(heroSubtitleLabel.snp.bottom).offset(24)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        nameTextField.snp.makeConstraints {
            $0.top.equalTo(nameLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }

        emailLabel.snp.makeConstraints {
            $0.top.equalTo(nameTextField.snp.bottom).offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        emailTextField.snp.makeConstraints {
            $0.top.equalTo(emailLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }

        passwordLabel.snp.makeConstraints {
            $0.top.equalTo(emailTextField.snp.bottom).offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        passwordTextField.snp.makeConstraints {
            $0.top.equalTo(passwordLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }

        repeatPasswordLabel.snp.makeConstraints {
            $0.top.equalTo(passwordTextField.snp.bottom).offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        repeatPasswordTextField.snp.makeConstraints {
            $0.top.equalTo(repeatPasswordLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }

        passwordRulesContainerView.snp.makeConstraints {
            $0.top.equalTo(repeatPasswordTextField.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        passwordRulesTitleLabel.snp.makeConstraints {
            $0.top.leading.trailing.equalToSuperview().inset(16)
        }

        passwordRulesLabel.snp.makeConstraints {
            $0.top.equalTo(passwordRulesTitleLabel.snp.bottom).offset(8)
            $0.leading.trailing.bottom.equalToSuperview().inset(16)
        }

        registerButton.snp.makeConstraints {
            $0.top.equalTo(passwordRulesContainerView.snp.bottom).offset(24)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }

        installGoogleSignInConstraints(below: registerButton)

        loginRowStack.snp.makeConstraints {
            $0.top.equalTo(googleSignInButton.snp.bottom).offset(24)
            $0.centerX.equalToSuperview()
        }

        privacyPolicyLabel.snp.makeConstraints {
            $0.top.equalTo(loginRowStack.snp.bottom).offset(24)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.bottom.equalToSuperview().offset(-24)
        }
    }

    override func handleGoogleSignIn(completion: @escaping (String?) -> Void) {
        viewModel.signInWithGoogle(from: self, completion: completion)
    }

    // MARK: - Actions
    @objc private func registerTapped() {
        view.endEditing(true)

        if let errorKey = viewModel.register(
            name: nameTextField.text,
            email: emailTextField.text,
            password: passwordTextField.text,
            passwordConfirmation: repeatPasswordTextField.text
        ) {
            showErrorAlert(message: errorKey.localized)
        }
    }

    @objc private func loginTapped() {
        view.endEditing(true)
        viewModel.loginTapped()
    }
}

// MARK: - UITextFieldDelegate
extension RegisterViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case nameTextField:
            emailTextField.becomeFirstResponder()
        case emailTextField:
            passwordTextField.becomeFirstResponder()
        case passwordTextField:
            repeatPasswordTextField.becomeFirstResponder()
        default:
            view.endEditing(true)
            scrollAuthFieldToVisible(registerButton, in: scrollView)
        }
        return true
    }

    func textFieldDidBeginEditing(_ textField: UITextField) {
        let target: UIView = (textField == repeatPasswordTextField) ? registerButton : textField
        scrollAuthFieldToVisible(target, in: scrollView)
    }
}
