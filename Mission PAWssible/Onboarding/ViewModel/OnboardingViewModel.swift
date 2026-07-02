//  OnboardingViewModel.swift
//  Mission PAWssible
//  Логика онбординга: шаги, завершение, переход к входу.

import Foundation

protocol OnboardingViewModelLogic: AnyObject {

    var steps: [OnboardingStep] { get }

    func loginTapped()
    func registerTapped()
}

final class OnboardingViewModel: OnboardingViewModelLogic {

    // MARK: - Output
    let steps: [OnboardingStep]

    private weak var router: OnboardingRouting?

    // MARK: - Init
    init(steps: [OnboardingStep], router: OnboardingRouting) {
        self.steps = steps
        self.router = router
    }

    // MARK: - Input
    func loginTapped() {
        AnalyticsService.log("onboarding_login_tap")
        router?.showLogin()
    }

    func registerTapped() {
        AnalyticsService.log("onboarding_register_tap")
        router?.showRegister()
    }
}
