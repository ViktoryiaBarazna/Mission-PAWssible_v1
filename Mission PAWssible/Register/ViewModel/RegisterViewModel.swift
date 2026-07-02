//  RegisterViewModel.swift
//  Mission PAWssible
//  Логика регистрации: валидация полей, создание аккаунта.

import Foundation
import UIKit

protocol RegisterViewModelLogic: GoogleSignInViewModel {
    func loginTapped()
    func register(name: String?, email: String?, password: String?, passwordConfirmation: String?) -> String?
}

final class RegisterViewModel: RegisterViewModelLogic {

    private weak var router: RegisterRouting?
    private let credentialsStore: UserCredentialsStoreProtocol

    // MARK: - Init
    init(router: RegisterRouting, credentialsStore: UserCredentialsStoreProtocol) {
        self.router = router
        self.credentialsStore = credentialsStore
    }

    // MARK: - GoogleSignInViewModel
    var googleAuthCredentialsStore: UserCredentialsStoreProtocol { credentialsStore }
    var googleAuthFlow: GoogleAuthService.Flow { .register }

    func completeGoogleSignIn() {
        router?.showMain()
    }

    // MARK: - Input
    func loginTapped() {
        AnalyticsService.log("register_login_navigate", parameters: ["source": "register"])
        router?.showLogin()
    }

    func register(name: String?, email: String?, password: String?, passwordConfirmation: String?) -> String? {
        let trimmedName = name?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let trimmedEmail = email?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let passwordText = password ?? ""
        let confirmationText = passwordConfirmation ?? ""

        if trimmedName.isEmpty {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_empty_name"])
            return "error_empty_name"
        }

        if trimmedEmail.isEmpty {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_empty_email"])
            return "error_empty_email"
        }

        if !AuthValidator.isValidEmail(trimmedEmail) {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_invalid_email"])
            return "error_invalid_email"
        }

        if passwordText.isEmpty {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_empty_password"])
            return "error_empty_password"
        }

        if !AuthValidator.isValidPassword(passwordText) {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_invalid_password"])
            return "error_invalid_password"
        }

        if confirmationText.isEmpty {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_empty_password_confirmation"])
            return "error_empty_password_confirmation"
        }

        if passwordText != confirmationText {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_password_mismatch"])
            return "error_password_mismatch"
        }

        if credentialsStore.isEmailRegistered(trimmedEmail) {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_email_already_registered"])
            return "error_email_already_registered"
        }

        guard credentialsStore.savePassword(email: trimmedEmail, password: passwordText) else {
            AnalyticsService.log("register_failure", parameters: ["error_code": "error_save_failed"])
            return "error_save_failed"
        }

        SessionStorage.completeRegistration(name: trimmedName, email: trimmedEmail)
        AnalyticsService.log("register_success")
        router?.showMain()
        return nil
    }
}
