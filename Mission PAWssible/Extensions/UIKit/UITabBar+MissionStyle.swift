//  UITabBar+MissionStyle.swift
//  Mission PAWssible
//  Оформление TabBar и обновление иконок при смене темы.

import UIKit

extension UITabBar {

    func applyMissionTabBarStyle() {
        let unselectedColor = ViewPalette.tabBarUnselectedGray.resolvedColor(with: traitCollection)
        let selectedColor = ViewPalette.accentGreen.resolvedColor(with: traitCollection)
        let normalTitleFont = UIFont.systemFont(ofSize: 10, weight: .regular)
        let selectedTitleFont = UIFont.systemFont(ofSize: 10, weight: .medium)

        tintColor = selectedColor
        unselectedItemTintColor = unselectedColor

        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .systemBackground

        [appearance.stackedLayoutAppearance, appearance.inlineLayoutAppearance, appearance.compactInlineLayoutAppearance]
            .forEach { layout in
                layout.normal.iconColor = unselectedColor
                layout.normal.titleTextAttributes = [
                    .foregroundColor: unselectedColor,
                    .font: normalTitleFont,
                ]
                layout.selected.iconColor = selectedColor
                layout.selected.titleTextAttributes = [
                    .foregroundColor: selectedColor,
                    .font: selectedTitleFont,
                ]
            }

        standardAppearance = appearance
        scrollEdgeAppearance = appearance
    }

    func installMissionTabBarTraitObserver(onItemsRefresh: @escaping () -> Void) {
        applyMissionTabBarStyle()
        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (tabBar: UITabBar, _) in
            tabBar.applyMissionTabBarStyle()
            onItemsRefresh()
        }
    }
}
