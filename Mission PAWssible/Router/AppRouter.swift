//  AppRouter.swift
//  Mission PAWssible
//  Центральный роутер навигации между экранами приложения.

import UIKit

final class AppRouter {

    // MARK: - Properties
    weak var window: UIWindow?
    weak var navigationController: UINavigationController?
    let credentialsStore: UserCredentialsStoreProtocol = UserCredentialsStore()

    // MARK: - Public
    func start(in window: UIWindow) {
        self.window = window

        let navigationController = UINavigationController()
        self.navigationController = navigationController
        navigationController.isNavigationBarHidden = true

        window.rootViewController = navigationController
        window.makeKeyAndVisible()

        showInitialScreen()
    }

    func selectTab(_ tab: AppRouterTab) {
        guard let tabBarController = window?.rootViewController as? MainTabBarViewController,
              let viewControllers = tabBarController.viewControllers,
              viewControllers.indices.contains(tab.rawValue) else { return }

        tabBarController.selectedIndex = tab.rawValue
    }

    func mainNavigationController() -> UINavigationController? {
        guard let tabBarController = window?.rootViewController as? MainTabBarViewController,
              let viewControllers = tabBarController.viewControllers,
              viewControllers.indices.contains(AppRouterTab.main.rawValue) else { return nil }

        return viewControllers[AppRouterTab.main.rawValue] as? UINavigationController
    }

    func diaryNavigationController() -> UINavigationController? {
        guard let tabBarController = window?.rootViewController as? MainTabBarViewController,
              let viewControllers = tabBarController.viewControllers,
              viewControllers.indices.contains(AppRouterTab.diary.rawValue) else { return nil }

        return viewControllers[AppRouterTab.diary.rawValue] as? UINavigationController
    }

    func galleryNavigationController() -> UINavigationController? {
        guard let tabBarController = window?.rootViewController as? MainTabBarViewController,
              let viewControllers = tabBarController.viewControllers,
              viewControllers.indices.contains(AppRouterTab.gallery.rawValue) else { return nil }

        return viewControllers[AppRouterTab.gallery.rawValue] as? UINavigationController
    }

    // MARK: - Private
    private func showInitialScreen() {
        if SessionStorage.isLoggedIn {
            showMain()
        } else if SessionStorage.isOnboardingCompleted {
            resetToLogin()
        } else {
            showOnboarding()
        }
    }
}
