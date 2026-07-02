//  GoogleSignInService.swift
//  Mission PAWssible

import FirebaseCore
import GoogleSignIn
import UIKit

enum GoogleSignInService {

    struct UserInfo {
        let email: String
        let name: String
    }

    static func configure() {
        guard let clientID = FirebaseApp.app()?.options.clientID else { return }
        GIDSignIn.sharedInstance.configuration = GIDConfiguration(clientID: clientID)
    }

    static func handle(url: URL) -> Bool {
        GIDSignIn.sharedInstance.handle(url)
    }

    static func signIn(
        from viewController: UIViewController,
        completion: @escaping (UserInfo?) -> Void
    ) {
        GIDSignIn.sharedInstance.signIn(withPresenting: viewController) { result, error in
            if error != nil {
                completion(nil)
                return
            }

            guard let profile = result?.user.profile else {
                completion(nil)
                return
            }

            let email = profile.email.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !email.isEmpty else {
                completion(nil)
                return
            }

            let name = profile.name.trimmingCharacters(in: .whitespacesAndNewlines)
            completion(UserInfo(email: email, name: name.isEmpty ? email : name))
        }
    }
}
