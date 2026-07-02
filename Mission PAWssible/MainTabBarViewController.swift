//  MainTabBarViewController.swift
//  Mission PAWssible

import UIKit

final class MainTabBarViewController: UITabBarController {

    // MARK: - Properties
    private let router: ProfileRouting & MainRouting

    private struct TabDescriptor {
        let titleKey: String
        let image: String
        let selectedImage: String
        let fallbackImage: String?
        let fallbackSelectedImage: String?
    }

    private let tabDescriptors: [TabDescriptor] = [
        TabDescriptor(
            titleKey: "tabbar_main",
            image: "house",
            selectedImage: "house.fill",
            fallbackImage: nil,
            fallbackSelectedImage: nil),
        TabDescriptor(
            titleKey: "tabbar_diary",
            image: "list.clipboard",
            selectedImage: "list.clipboard.fill",
            fallbackImage: "list.bullet.clipboard",
            fallbackSelectedImage: "list.bullet.clipboard.fill"),
        TabDescriptor(
            titleKey: "tabbar_photogallery",
            image: "photo.on.rectangle",
            selectedImage: "photo.on.rectangle.fill",
            fallbackImage: "photo",
            fallbackSelectedImage: "photo.fill"),
        TabDescriptor(
            titleKey: "tabbar_maps",
            image: "map",
            selectedImage: "map.fill",
            fallbackImage: nil,
            fallbackSelectedImage: nil),
        TabDescriptor(
            titleKey: "tabbar_profile",
            image: "person",
            selectedImage: "person.fill",
            fallbackImage: nil,
            fallbackSelectedImage: nil),
    ]

    // MARK: - Init
    init(router: ProfileRouting & MainRouting) {
        self.router = router
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        delegate = self
        setupTabs()
        tabBar.installMissionTabBarTraitObserver { [weak self] in
            self?.applyTabBarItems()
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        setupStatusBar()
        applyTabBarItems()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        if let statusBarView = view.window?.viewWithTag(999) {
            let statusBarFrame = view.window?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
            statusBarView.frame = statusBarFrame
        }
    }

    // MARK: - Layout
    private func setupStatusBar() {
        guard view.window?.viewWithTag(999) == nil else { return }

        let statusBarFrame = view.window?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
        let statusBarView = UIView(frame: statusBarFrame)
        statusBarView.tag = 999
        statusBarView.translatesAutoresizingMaskIntoConstraints = false

        statusBarView.backgroundColor = ViewPalette.mainThemeBackground
        statusBarView.registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (view: UIView, _) in
            view.backgroundColor = ViewPalette.mainThemeBackground
        }

        view.window?.addSubview(statusBarView)
    }

    private func setupTabs() {
        let mainNav = UINavigationController(rootViewController: MainViewController(router: router))
        let diaryNav = UINavigationController(rootViewController: DiaryViewController())
        let galleryNav = UINavigationController(
            rootViewController: PhotoGalleryViewController(
                viewModel: PhotoGalleryViewModel(mode: .all),
                router: router
            )
        )
        let mapsNav = UINavigationController(
            rootViewController: MapsViewController(viewModel: MapsViewModel())
        )
        let profileNav = UINavigationController(
            rootViewController: ProfileViewController(viewModel: ProfileViewModel(router: router))
        )

        viewControllers = [mainNav, diaryNav, galleryNav, mapsNav, profileNav]
        applyTabBarItems()
    }

    private func applyTabBarItems() {
        guard let viewControllers, viewControllers.count == tabDescriptors.count else { return }

        zip(viewControllers, tabDescriptors).forEach { controller, descriptor in
            controller.tabBarItem = makeTabBarItem(from: descriptor)
        }
    }

    // MARK: - Private
    private func makeTabBarItem(from descriptor: TabDescriptor) -> UITabBarItem {
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 22, weight: .light)

        let icon = tabBarSymbol(
            descriptor.image,
            config: iconConfig,
            fallback: descriptor.fallbackImage
        )
        let selectedIcon = tabBarSymbol(
            descriptor.selectedImage,
            config: iconConfig,
            fallback: descriptor.fallbackSelectedImage
        )

        return UITabBarItem(
            title: descriptor.titleKey.localized,
            image: icon,
            selectedImage: selectedIcon
        )
    }

    private func tabBarSymbol(
        _ name: String,
        config: UIImage.SymbolConfiguration,
        fallback: String?
    ) -> UIImage? {
        let symbol = UIImage(systemName: name, withConfiguration: config)
            ?? fallback.flatMap { UIImage(systemName: $0, withConfiguration: config) }
        return symbol?.withRenderingMode(.alwaysTemplate)
    }
}

// MARK: - UITabBarControllerDelegate
extension MainTabBarViewController: UITabBarControllerDelegate {
    private static let tabNames = ["main", "diary", "gallery", "maps", "profile"]

    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        if let index = tabBarController.viewControllers?.firstIndex(of: viewController),
           Self.tabNames.indices.contains(index) {
            AnalyticsService.log("tab_select", parameters: ["tab": Self.tabNames[index]])
        }

        guard let navigationController = viewController as? UINavigationController,
              let mainViewController = navigationController.viewControllers.first as? MainViewController else {
            return
        }
        mainViewController.refreshVisibleContent()
    }
}
