//  SessionStorage+NotificationHistory.swift
//  Mission PAWssible
//  Сохранение истории уведомлений пользователя.

import Foundation

extension SessionStorage {

    // MARK: - Read

    /// История push-уведомлений текущего пользователя.
    static func notificationHistory() -> [AppNotificationRecord] {
        guard let email = currentUserEmail else { return [] }
        return loadJSON([AppNotificationRecord].self, key: notificationHistoryKey(email: email)) ?? []
    }

    // MARK: - Write

    /// Полностью перезаписывает историю уведомлений.
    static func persistNotificationHistory(_ records: [AppNotificationRecord]) {
        guard let email = currentUserEmail else { return }
        saveJSON(records, key: notificationHistoryKey(email: email))
    }

    /// Очищает историю уведомлений.
    static func clearNotificationHistory() {
        guard let email = currentUserEmail else { return }
        defaults.removeObject(forKey: notificationHistoryKey(email: email))
    }

    // MARK: - Private

    private static func notificationHistoryKey(email: String) -> String {
        userKey(SessionStorageKeys.Prefix.notificationHistory, email: email)
    }
}
