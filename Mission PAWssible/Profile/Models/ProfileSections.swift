//  ProfileModels.swift
//  Mission PAWssible
//  Секции таблицы профиля (владелец, контакты, уведомления, тема).

import UIKit

enum ProfileSections: Int, CaseIterable {
    case ownerInfo
    case notifications
    case appTheme

    // MARK: - Properties
    var headerTitleKey: String? {
        switch self {
        case .ownerInfo: return nil
        case .notifications: return "profile_notifications_section"
        case .appTheme: return "profile_app_theme_section"
        }
    }

    var rowCount: Int {
        switch self {
        case .ownerInfo: return 4
        case .notifications: return ProfileNotification.allCases.count + 1
        case .appTheme: return 1
        }
    }
}
