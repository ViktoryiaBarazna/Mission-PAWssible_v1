//  AppThemeManager.swift
//  Mission PAWssible
//  Светлая / тёмная тема всего приложения 

import UIKit

enum AppThemeManager {

    // MARK: - Keys
    private static let darkThemeEnabledKey = "appDarkThemeEnabled"

    // MARK: - Public
    static var isDarkThemeEnabled: Bool {
        get { UserDefaults.standard.bool(forKey: darkThemeEnabledKey) }
        set {
            UserDefaults.standard.set(newValue, forKey: darkThemeEnabledKey)
            applyThemeToAllWindows()
        }
    }

    static func applySavedTheme(to window: UIWindow) {
        window.overrideUserInterfaceStyle = isDarkThemeEnabled ? .dark : .light
    }

    // MARK: - Private
    private static func applyThemeToAllWindows() {
        let style: UIUserInterfaceStyle = isDarkThemeEnabled ? .dark : .light
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap(\.windows)
            .forEach { $0.overrideUserInterfaceStyle = style }
    }
}
