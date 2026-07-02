//  LoginViewController.swift
//  Mission PAWssible
//  Экран входа: email, пароль, переход к регистрации.

import UIKit
import SnapKit

final class LoginViewController: AuthFormViewController {

    // MARK: - ViewModel
    private let viewModel: LoginViewModelLogic

    // MARK: - Subviews
    private let emailLabel = UILabel()
    private let emailTextField = UITextField()
    private let passwordLabel = UILabel()
    private let passwordTextField = UITextField()
    private let loginButton = UIButton(type: .system)
    private let accountRowStack = UIStackView()
    private let noAccountLabel = UILabel()
    private let registerButton = UIButton(type: .system)

    // MARK: - Init
    init(viewModel: LoginViewModelLogic) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        setNavigationTitle("login_head".localized)
        setHero(title: "login_title".localized, subtitle: "login_subtitle".localized)
        super.viewDidLoad()
    }

    // MARK: - AuthFormViewController
    override func setupFormSubviews() {
        emailLabel.text = "login_register_email".localized
        FormScreenStyling.styleAuthFieldLabel(emailLabel)
        emailTextField.configureAsEmailField(
            placeholder: "email_placeholder".localized,
            delegate: self
        )

        passwordLabel.text = "login_register_password".localized
        FormScreenStyling.styleAuthFieldLabel(passwordLabel)
        passwordTextField.configureAsPasswordField(
            placeholder: "login_password_placeholder".localized,
            returnKey: .done,
            delegate: self
        )

        loginButton.setTitle("login_button".localized, for: .normal)
        ButtonStyling.stylePrimary(loginButton)
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)

        noAccountLabel.text = "login_no_account".localized
        FormScreenStyling.styleAuthPrompt(noAccountLabel)

        registerButton.setTitle("register_button".localized, for: .normal)
        ButtonStyling.styleText(registerButton, fontSize: 17)
        registerButton.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)

        accountRowStack.axis = .horizontal
        accountRowStack.alignment = .center
        accountRowStack.spacing = 4

        [
            emailLabel,
            emailTextField,
            passwordLabel,
            passwordTextField,
            loginButton,
            accountRowStack
        ]
        .forEach { contentView.addSubview($0) }

        [noAccountLabel, registerButton].forEach { accountRowStack.addArrangedSubview($0) }
    }

    override func setupFormConstraints() {
        emailLabel.snp.makeConstraints {
            $0.top.equalTo(heroSubtitleLabel.snp.bottom).offset(32)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        emailTextField.snp.makeConstraints {
            $0.top.equalTo(emailLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }

        passwordLabel.snp.makeConstraints {
            $0.top.equalTo(emailTextField.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        passwordTextField.snp.makeConstraints {
            $0.top.equalTo(passwordLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }

        loginButton.snp.makeConstraints {
            $0.top.equalTo(passwordTextField.snp.bottom).offset(28)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }

        installGoogleSignInConstraints(below: loginButton)

        accountRowStack.snp.makeConstraints {
            $0.top.equalTo(googleSignInButton.snp.bottom).offset(28)
            $0.centerX.equalToSuperview()
            $0.bottom.equalToSuperview().offset(-24)
        }
    }

    override func handleGoogleSignIn(completion: @escaping (String?) -> Void) {
        viewModel.signInWithGoogle(from: self, completion: completion)
    }

    // MARK: - Actions
    @objc private func loginTapped() {
        view.endEditing(true)

        if let errorKey = viewModel.login(
            email: emailTextField.text,
            password: passwordTextField.text
        ) {
            showErrorAlert(message: errorKey.localized)
        }
    }

    @objc private func registerTapped() {
        viewModel.registerTapped()
    }
}

// MARK: - UITextFieldDelegate
extension LoginViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == emailTextField {
            passwordTextField.becomeFirstResponder()
        } else {
            view.endEditing(true)
            scrollAuthFieldToVisible(loginButton, in: scrollView)
        }
        return true
    }

    func textFieldDidBeginEditing(_ textField: UITextField) {
        let target: UIView = (textField == passwordTextField) ? loginButton : textField
        scrollAuthFieldToVisible(target, in: scrollView)
    }
}
