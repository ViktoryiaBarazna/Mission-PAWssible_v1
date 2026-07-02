//  GoogleAuthService.swift
//  Mission PAWssible

import UIKit

enum GoogleAuthService {

    enum Flow {
        case register
        case login
    }

    static func signIn(
        from viewController: UIViewController,
        flow: Flow,
        credentialsStore: UserCredentialsStoreProtocol,
        onSuccess: @escaping () -> Void,
        completion: @escaping (String?) -> Void
    ) {
        GoogleSignInService.signIn(from: viewController) { userInfo in
            guard let userInfo else { return }

            let email = userInfo.email
            let isRegistered = credentialsStore.isEmailRegistered(email)

            switch flow {
            case .register:
                guard !isRegistered else {
                    completion("error_email_already_registered")
                    return
                }
                guard credentialsStore.saveGoogleAccount(email: email) else {
                    completion("error_save_failed")
                    return
                }
                SessionStorage.completeRegistration(name: userInfo.name, email: email)

            case .login:
                if !isRegistered {
                    guard credentialsStore.saveGoogleAccount(email: email) else {
                        completion("error_save_failed")
                        return
                    }
                    SessionStorage.completeRegistration(name: userInfo.name, email: email)
                } else {
                    SessionStorage.persistSession(email: email)
                }
            }

            AnalyticsService.log("google_sign_in", parameters: ["flow": flow == .register ? "register" : "login"])
            onSuccess()
        }
    }
}
