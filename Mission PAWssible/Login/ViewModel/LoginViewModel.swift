//  LoginViewModel.swift
//  Mission PAWssible
//  Логика входа: проверка данных, сохранение сессии.

import Foundation
import UIKit

protocol LoginViewModelLogic: GoogleSignInViewModel {
    func login(email: String?, password: String?) -> String?
    func registerTapped()
}

final class LoginViewModel: LoginViewModelLogic {

    private weak var router: LoginRouting?
    private let credentialsStore: UserCredentialsStoreProtocol

    // MARK: - Init
    init(router: LoginRouting, credentialsStore: UserCredentialsStoreProtocol) {
        self.router = router
        self.credentialsStore = credentialsStore
    }

    // MARK: - GoogleSignInViewModel
    var googleAuthCredentialsStore: UserCredentialsStoreProtocol { credentialsStore }
    var googleAuthFlow: GoogleAuthService.Flow { .login }

    func completeGoogleSignIn() {
        router?.showMain()
    }

    // MARK: - Input
    func login(email: String?, password: String?) -> String? {
        let trimmedEmail = email?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let passwordText = password ?? ""

        if trimmedEmail.isEmpty {
            AnalyticsService.log("login_failure", parameters: ["error_code": "error_empty_email"])
            return "error_empty_email"
        }

        if passwordText.isEmpty {
            AnalyticsService.log("login_failure", parameters: ["error_code": "error_empty_password"])
            return "error_empty_password"
        }

        if !credentialsStore.isEmailRegistered(trimmedEmail) {
            AnalyticsService.log("login_failure", parameters: ["error_code": "error_email_not_registered"])
            return "error_email_not_registered"
        }

        guard let savedPassword = credentialsStore.loadPassword(email: trimmedEmail) else {
            AnalyticsService.log("login_failure", parameters: ["error_code": "error_invalid_credentials"])
            return "error_invalid_credentials"
        }

        if savedPassword != passwordText {
            AnalyticsService.log("login_failure", parameters: ["error_code": "error_invalid_credentials"])
            return "error_invalid_credentials"
        }

        SessionStorage.persistSession(email: trimmedEmail)
        AnalyticsService.log("login_success")
        router?.showMain()
        return nil
    }

    func registerTapped() {
        AnalyticsService.log("login_register_navigate", parameters: ["source": "login"])
        router?.showRegister()
    }
}
