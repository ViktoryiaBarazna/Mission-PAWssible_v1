//  ProfileViewModel.swift
//  Mission PAWssible
//  Логика экрана профиля: данные владельца, переключатели, выход.

import Foundation
import UIKit

protocol ProfileViewModelLogic: AnyObject {
    var ownerData: Bindable<ProfileOwnerData> { get }
    var notificationSwitchValues: Bindable<[Bool]> { get }
    var isDarkThemeOn: Bindable<Bool> { get }

    func viewDidLoad()
    func viewWillAppearRefresh()
    func savePhone(_ text: String)
    func saveAddress(_ text: String)
    func saveAvatar(_ image: UIImage)
    func setNotification(_ item: ProfileNotification, isOn: Bool, completion: @escaping (Bool) -> Void)
    func checkNotificationsOnAppear()
    func setDarkTheme(isOn: Bool)
    func logout()
}

final class ProfileViewModel: ProfileViewModelLogic {

    // MARK: - Output
    let ownerData: Bindable<ProfileOwnerData>
    let notificationSwitchValues: Bindable<[Bool]>
    let isDarkThemeOn: Bindable<Bool>

    private weak var router: ProfileRouting?

    // MARK: - Init
    init(router: ProfileRouting) {
        self.router = router
        self.ownerData = Bindable(
            ProfileOwnerData(displayName: "", email: "", phone: "", address: "", avatarImageData: nil)
        )
        self.notificationSwitchValues = Bindable(
            Array(repeating: false, count: ProfileNotification.allCases.count)
        )
        self.isDarkThemeOn = Bindable(AppThemeManager.isDarkThemeEnabled)
    }

    // MARK: - Input
    func viewDidLoad() {
        viewWillAppearRefresh()
    }

    func viewWillAppearRefresh() {
        refreshOwnerData()
        refreshNotificationSwitchValues()
        isDarkThemeOn.value = AppThemeManager.isDarkThemeEnabled
    }

    func savePhone(_ text: String) {
        SessionStorage.setProfilePhone(sanitizePhone(text))
        AnalyticsService.log("profile_phone_update")
        refreshOwnerData()
    }

    func saveAddress(_ text: String) {
        SessionStorage.setProfileAddress(String(text.prefix(100)))
        AnalyticsService.log("profile_address_update")
        refreshOwnerData()
    }

    func saveAvatar(_ image: UIImage) {
        SessionStorage.setProfileAvatar(image)
        AnalyticsService.log("profile_avatar_update")
        refreshOwnerData()
    }

    func setNotification(_ item: ProfileNotification, isOn: Bool, completion: @escaping (Bool) -> Void) {
        NotificationService.shared.setNotification(item, isOn: isOn) { [weak self] granted in
            AnalyticsService.log("profile_notification_toggle", parameters: [
                "type": item == .medications ? "medications" : "news",
                "enabled": isOn,
                "permission_granted": granted,
            ])
            self?.refreshNotificationSwitchValues()
            completion(granted)
        }
    }

    func checkNotificationsOnAppear() {
        NotificationService.shared.checkPermissionAndScheduleIfNeeded()
        refreshNotificationSwitchValues()
    }

    func setDarkTheme(isOn: Bool) {
        AppThemeManager.isDarkThemeEnabled = isOn
        isDarkThemeOn.value = isOn
        AnalyticsService.log("profile_theme_toggle", parameters: [
            "dark_mode": isOn,
        ])
    }

    func logout() {
        AnalyticsService.log("profile_logout")
        router?.logout()
    }

    // MARK: - Private
    private func refreshOwnerData() {
        ownerData.value = ProfileOwnerData(
            displayName: displayName(),
            email: SessionStorage.savedEmail ?? "",
            phone: SessionStorage.profilePhone(),
            address: SessionStorage.profileAddress(),
            avatarImageData: SessionStorage.profileAvatarData()
        )
    }

    private func refreshNotificationSwitchValues() {
        notificationSwitchValues.value = ProfileNotification.allCases.map {
            NotificationService.shared.isOn($0)
        }
    }

    private func displayName() -> String {
        SessionStorage.greetingName()
    }

    private func sanitizePhone(_ raw: String) -> String {
        var result = ""
        var hasPlus = false

        for char in raw {
            if char == "+", result.isEmpty, !hasPlus {
                result.append("+")
                hasPlus = true
            } else if char.isNumber {
                result.append(char)
            }
        }
        return result
    }
}
