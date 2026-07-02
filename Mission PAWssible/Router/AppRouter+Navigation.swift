//  AppRouter+Navigation.swift
//  Mission PAWssible
//  Переходы между экранами и соответствие протоколам роутинга.

import UIKit

extension AppRouter {

    private func makeLoginViewController() -> LoginViewController {
        let viewModel = LoginViewModel(
            router: self,
            credentialsStore: credentialsStore)
        return LoginViewController(viewModel: viewModel)
    }

    func showOnboarding() {
        let viewModel = OnboardingViewModel(
            steps: OnboardingContent.onboardingSteps,
            router: self
        )
        let onboarding = OnboardingViewController(viewModel: viewModel)
        navigationController?.setViewControllers([onboarding], animated: false)
        navigationController?.isNavigationBarHidden = true
    }

    func showLogin() {
        guard let navigationController else { return }

        navigationController.setNavigationBarHidden(false, animated: false)
        navigationController.pushViewController(makeLoginViewController(), animated: true)
    }

    func resetToLogin() {
        guard let navigationController else { return }

        navigationController.setViewControllers([makeLoginViewController()], animated: false)
        navigationController.setNavigationBarHidden(false, animated: false)
    }

    func showRegister() {
        guard let navigationController else { return }

        let viewModel = RegisterViewModel(router: self, credentialsStore: credentialsStore)
        let register = RegisterViewController(viewModel: viewModel)

        navigationController.setNavigationBarHidden(false, animated: false)
        navigationController.pushViewController(register, animated: true)
    }

    func showMain() {
        guard let window else { return }

        window.rootViewController = MainTabBarViewController(router: self)
        window.makeKeyAndVisible()
    }

    func showDiary(_ mode: DiaryRoute) {
        switch mode {
        case .list:
            DiaryNavigationStore.setPendingAdd(false)
            DiaryNavigationStore.setPendingEvent(nil)
        case .event(let eventID):
            DiaryNavigationStore.setPendingAdd(false)
            DiaryNavigationStore.setPendingEvent(eventID)
        case .addNew:
            DiaryNavigationStore.setPendingAdd(true)
            DiaryNavigationStore.setPendingEvent(nil)
        }

        diaryNavigationController()?.popToRootViewController(animated: false)
        selectTab(AppRouterTab.diary)
    }

    func showPetCard(mode: PetCardMode) {
        guard let navigationController = mainNavigationController() else { return }

        navigationController.setNavigationBarHidden(false, animated: false)
        let petCard = PetCardViewController(viewModel: PetCardViewModel(mode: mode))
        navigationController.pushViewController(petCard, animated: true)
    }

    func showPhotoGallery() {
        galleryNavigationController()?.popToRootViewController(animated: false)
        selectTab(AppRouterTab.gallery)
    }

    func showFavoritePhotos() {
        guard let navigationController = galleryNavigationController() else { return }

        navigationController.setNavigationBarHidden(false, animated: false)
        let favorites = PhotoGalleryViewController(viewModel: PhotoGalleryViewModel(mode: .favorites), router: self)
        navigationController.pushViewController(favorites, animated: true)
    }

    func logout() {
        guard let window else { return }

        SessionStorage.clearOnLogout()

        let navigationController = UINavigationController()
        self.navigationController = navigationController
        navigationController.isNavigationBarHidden = true

        window.rootViewController = navigationController
        window.makeKeyAndVisible()

        resetToLogin()
    }
}

// MARK: - Routing
extension AppRouter: OnboardingRouting {}
extension AppRouter: LoginRouting {}
extension AppRouter: RegisterRouting {}
extension AppRouter: MainRouting {}
extension AppRouter: ProfileRouting {}
