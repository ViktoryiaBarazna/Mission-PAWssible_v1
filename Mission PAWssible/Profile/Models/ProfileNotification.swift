//  ProfileNotification.swift
//  Mission PAWssible
//  Типы настроек уведомлений в профиле.

enum ProfileNotification: Int, CaseIterable {
    case medications
    case news

    // MARK: - Properties
    var titleKey: String {
        switch self {
        case .medications: return "profile_notif_meds_title"
        case .news: return "profile_notif_news_title"
        }
    }

    var subtitleKey: String {
        switch self {
        case .medications: return "profile_notif_meds_subtitle"
        case .news: return "profile_notif_news_subtitle"
        }
    }

    var storageKey: String {
        switch self {
        case .medications: return "profileSwitchMedications"
        case .news: return "profileSwitchNews"
        }
    }
}
