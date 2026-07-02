//  GoogleSignInViewModel.swift
//  Mission PAWssible

import UIKit

protocol GoogleSignInViewModel: AnyObject {
    var googleAuthCredentialsStore: UserCredentialsStoreProtocol { get }
    var googleAuthFlow: GoogleAuthService.Flow { get }
    func completeGoogleSignIn()
}

extension GoogleSignInViewModel {
    func signInWithGoogle(from viewController: UIViewController, completion: @escaping (String?) -> Void) {
        GoogleAuthService.signIn(
            from: viewController,
            flow: googleAuthFlow,
            credentialsStore: googleAuthCredentialsStore,
            onSuccess: { [weak self] in self?.completeGoogleSignIn() },
            completion: completion
        )
    }
}
